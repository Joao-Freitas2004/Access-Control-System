import domain.User
import utils.getEnv
import utils.pow
import java.security.MessageDigest
import java.security.SecureRandom
import java.util.Base64

object Users {
    private val usersFile = FileAccess(getEnv(USERS_FILE_ENV_NAME))
    private const val HASH_ALGORITHM = "SHA-256"
    private const val SALT_LENGTH = 16
    private var init = false

    private data class UserWithAuthData(
        val uin: Int,
        val pinHash: String,
        val salt: String,
        val name: String,
        val message: String? = null,
    )

    private fun UserWithAuthData.toUser() = User(uin = uin, name = name, message = message)

    private val users = mutableMapOf<Int, UserWithAuthData>()

    /**
     * Initializes this object, reading the users from file
     */
    fun init() {
        if (!init) {
            // uin, pinHash, salt, name, message?
            usersFile.useEntries {
                val uin = it[0].toInt()
                users[uin] = UserWithAuthData(
                    uin = uin,
                    pinHash = it[1],
                    salt = it[2],
                    name = it[3],
                    message = it.getOrNull(4),
                )
            }
            init = true
        }
    }

    private fun requireInit() {
        if (!init) throw IllegalStateException("Users not initialized")
    }

    private fun generateSalt(): String {
        val random = SecureRandom()
        val salt = ByteArray(SALT_LENGTH)
        random.nextBytes(salt)
        return Base64.getEncoder().encodeToString(salt)
    }

    private fun getPinHash(pin: Int, salt: String): String {
        val md = MessageDigest.getInstance(HASH_ALGORITHM)
        val hashedPin = md.digest("$pin$salt".toByteArray())
        return hashedPin.joinToString("") { "%02x".format(it) }
    }

    /**
     * Inserts a new user in memory
     * @return the id of the user or null if no more users can be created
     */
    fun insertUser(name: String, pin: Int): Int? {
        requireInit()

        val uin = getNextUIN() ?: return null
        val salt = generateSalt()
        users[uin] = UserWithAuthData(
            uin = uin,
            pinHash = getPinHash(pin, salt),
            salt = salt,
            name = name,
        )
        return uin
    }

    /**
     * Gets the user with the given uin
     * @return the [User] or null if the login data is invalid
     */
    fun getUser(uin: Int, pin: Int): User? {
        requireInit()

        val user = users[uin] ?: return null
        val pinHash = getPinHash(pin, user.salt)
        if (pinHash != user.pinHash) return null
        return user.toUser()
    }

    /**
     * Returns all users
     */
    fun getUsers(): List<User> {
        requireInit()
        return users.values.map { it.toUser() }
    }

    /**
     * Returns the name of the specified user if it exists
     */
    fun getUserName(uin: Int): String? {
        requireInit()
        return users[uin]?.name
    }

    /**
     * Deletes the specified user in memory
     */
    fun deleteUser(uin: Int) {
        requireInit()
        users.remove(uin)
    }

    /**
     * Changes the pin of the given user
     * @throws IllegalStateException if the user does not exist
     */
    fun changePIN(uin: Int, newPin: Int) {
        requireInit()

        val user = users[uin] ?: throw IllegalStateException("User does not exist")
        val newSalt = generateSalt()
        val newPinHash = getPinHash(newPin, newSalt)
        users[uin] = user.copy(pinHash = newPinHash, salt = newSalt)
    }

    /**
     * Adds the given message to the specified user
     * @throws IllegalStateException if the user does not exist
     */
    fun addMessage(uin: Int, message: String) {
        requireInit()

        val user = users[uin] ?: throw IllegalStateException("User does not exist")
        users[uin] = user.copy(message = message)
    }

    /**
     * Acknowledges the message of the specified user
     * @throws IllegalStateException if the user does not exist
     */
    fun ackMessage(uin: Int) {
        requireInit()

        val user = users[uin] ?: throw IllegalStateException("User does not exist")
        users[uin] = user.copy(message = null)
    }

    private fun getNextUIN(): Int? {
        repeat(10.pow(UIN_SIZE)) {
            if (users[it] == null) return it
        }
        return null
    }

    /**
     * Saves the changes in memory, rewriting the users file
     */
    fun save() {
        requireInit()

        usersFile.clear()
        users.values.forEach {
            val args = mutableListOf(it.uin, it.pinHash, it.salt, it.name)
            if (it.message != null) args.add(it.message)
            usersFile.appendEntry(*args.toTypedArray())
        }
    }
}
