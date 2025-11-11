import domain.User
import isel.leic.utils.Time
import utils.StdioUtils
import java.time.Duration
import java.time.LocalDateTime
import kotlin.time.Duration.Companion.seconds

private data class MaintenanceOperation(
    val name: String,
    val action: () -> Unit,
)

object App {
    private const val ACK_MESSAGE_KEY = '*'
    private const val CHANGE_PIN_KEY = '#'

    private const val OPEN_VELOCITY = 15
    private const val CLOSE_VELOCITY = 15

    private val USER_ACTION_WAIT_DURATION = 5.seconds
    private val DOOR_OPEN_DURATION = 10.seconds
    private val WELCOME_DURATION = 1.seconds
    private val MSG_DURATION = 2.seconds

    private var init = false
    private var exit = false

    private val maintenanceOptions = listOf(
        MaintenanceOperation(
            name = "Insert User",
            action = ::insertUser,
        ),
        MaintenanceOperation(
            name = "Remove User",
            action = ::removeUser,
        ),
        MaintenanceOperation(
            name = "Insert User Message",
            action = ::insertUserMessage,
        ),
        MaintenanceOperation(
            name = "List Users",
            action = ::listUsers,
        ),
        MaintenanceOperation(
            name = "Shutdown",
            action = ::shutdown,
        ),
    )

    /**
     * Initializes this object (this also initializes [M], [TUI], [Users] and [DoorMechanism])
     */
    fun init() {
        if (!init) {
            M.init()
            TUI.init()
            Users.init()
            DoorMechanism.init()
            init = true
        }
    }

    private fun requireInit() {
        if (!init) throw IllegalStateException("App not initialized")
    }

    /**
     * Runs the Access Control System
     */
    fun run() {
        requireInit()
        while (!exit) {
            if (M.isInMaintenance()) runMaintenance()
            else runAccess()
        }
        println("Bye!")
    }

    /**
     * Runs the access procedure
     */
    private fun runAccess() {
        waitDoor()
        val user = readUser() ?: return
        Log.logAccess(user.uin, user.name)
        TUI.displayAndClear("Welcome!", WELCOME_DURATION)
        TUI.displayUserInfo(user)

        // wait for user action (change PIN, ack message)
        while (true) {
            when (TUI.waitKey(USER_ACTION_WAIT_DURATION)) {
                null -> break
                CHANGE_PIN_KEY -> changePIN(user.uin)
                ACK_MESSAGE_KEY -> {
                    Users.ackMessage(user.uin)
                    TUI.displayUserInfo(user.copy(message = "Message deleted"))
                }
            }
        }

        openWaitClose()
    }

    /**
     * Opens the door, waits for [DOOR_OPEN_DURATION] and closes the door,
     * displaying information on the [TUI]
     */
    private fun openWaitClose() {
        TUI.write("Opening...")
        DoorMechanism.open(OPEN_VELOCITY)
        waitDoor()

        val closeAt = LocalDateTime.now().plusNanos(DOOR_OPEN_DURATION.inWholeNanoseconds)
        while (true) {
            val secsLeft = Duration.between(LocalDateTime.now(), closeAt).toSeconds()
            if (secsLeft <= 0) break
            TUI.write("Closing in ${secsLeft}s")
            Time.sleep(500)
        }

        TUI.write("Closing...")
        DoorMechanism.close(CLOSE_VELOCITY)
    }

    /**
     * Runs the maintenance procedure
     */
    private fun runMaintenance() {
        TUI.write("Out of Service")
        do {
            maintenanceOptions.forEachIndexed { i, op ->
                println("${i + 1}. ${op.name}")
            }
            val option = StdioUtils.readIntInRangeOrNull(
                prompt = "\nSelect an option: ",
                range = 1..maintenanceOptions.size,
            ) ?: continue
            maintenanceOptions[option - 1].action()
        } while (!exit && M.isInMaintenance())
        println("Exiting maintenance mode...")
    }

    /**
     * Waits for the door to finish opening/closing
     */
    private fun waitDoor() {
        while (!DoorMechanism.finished()) {
            Time.sleep(50)
        }
    }

    /**
     * Changes the PIN of the specified user, reading the required values from the hardware
     */
    private fun changePIN(uin: Int) {
        while (true) {
            val newPin = TUI.readPIN("Insert new PIN:") ?: break
            val repeatNewPin = TUI.readPIN("Repeat new PIN:") ?: break
            if (newPin != repeatNewPin) {
                TUI.displayAndClear("PIN mismatch", MSG_DURATION)
                continue
            }
            Users.changePIN(uin, newPin)
            TUI.displayAndClear("PIN changed", MSG_DURATION)
            return
        }
    }

    /**
     * Reads a user by reading the required values (UIN, PIN) from the hardware and validating them
     * @return the [User] or null if the login failed
     */
    private fun readUser(): User? {
        val uin = TUI.readUIN() ?: return null
        val pin = TUI.readPIN("Insert your PIN:") ?: return null
        val user = Users.getUser(uin, pin)
        if (user != null) return user

        TUI.displayAndClear("Invalid login", MSG_DURATION)
        return null
    }

    /**
     * Inserts a new user in the system by reading the required values from the standard input
     */
    private fun insertUser() {
        val name = StdioUtils.readUserName()
        val pin = StdioUtils.readPIN()
        val uin = Users.insertUser(name, pin)
        if (uin == null) {
            println("No more users can be created")
            return
        }
        println("User created with UIN = ${uin.toString().padStart(UIN_SIZE, '0')}")
    }

    /**
     * Removes a user from the system by reading the required values from the standard input
     */
    private fun removeUser() {
        val uin = StdioUtils.readUIN()
        val userName = Users.getUserName(uin)
        if (userName == null) {
            println("User does not exist")
            return
        }
        print("Are you sure you want to delete the user '$userName'? (y/n)> ")
        if (readln() == "y") {
            Users.deleteUser(uin)
            println("User deleted")
        }
    }

    /**
     * Inserts a message for a user by reading the required values from the standard input
     */
    private fun insertUserMessage() {
        val uin = StdioUtils.readUIN()
        val name = Users.getUserName(uin)
        if (name == null) {
            println("User does not exist")
            return
        }
        val message = StdioUtils.readMessage()
        Users.addMessage(uin, message)
    }

    /**
     * Lists the users
     */
    private fun listUsers() {
        Users.getUsers().forEach {
            val uinStr = it.uin.toString().padStart(UIN_SIZE, '0')
            println("$uinStr. ${it.name}")
        }
    }

    /**
     * Shuts down the system
     */
    private fun shutdown() {
        Users.save()
        exit = true
    }
}
