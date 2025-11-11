import domain.User
import isel.leic.utils.Time
import java.security.InvalidParameterException
import java.time.LocalDateTime
import java.time.format.DateTimeFormatter
import kotlin.math.ceil
import kotlin.time.Duration

object TUI {
    private var init = false

    /**
     * Initializes this object (this also initializes [LCD] and [KBD])
     */
    fun init() {
        if (!init) {
            LCD.init()
            KBD.init()
            init = true
        }
    }

    private fun requireInit() {
        if (!init) throw IllegalStateException("TUI is not initialized")
    }

    /**
     * Reads an [Int] value from the hardware (the LCD is cleared after)
     * @param prompt the text to display on the LCD
     * @param size the number of digits of the number
     * @param hide whether to hide keyboard input values on the LCD or not
     * @return the value read or null if the operation was aborted
     */
    private fun readInt(prompt: String, size: Int, hide: Boolean = false): Int? {
        write(prompt)

        val readAtLine = (prompt.length + 1) / LCD.COLUMNS
        val readAtCol = prompt.length - readAtLine * LCD.COLUMNS

        var value = 0
        var digitsTyped = 0
        while (digitsTyped < size) {
            val key = KBD.waitKey(KEY_TIMEOUT.inWholeMilliseconds)
            if (key == KBD.NONE) return null
            if (key == DELETE_KEY) {
                return if (digitsTyped == 0) null
                else readInt(prompt, size, hide)
            }
            val digit = key.digitToIntOrNull() ?: continue
            value = value * 10 + digit

            // Write the keys on the LCD
            LCD.cursor(readAtLine, readAtCol + digitsTyped)
            LCD.write(if (hide) '*' else key)

            digitsTyped++
        }
        LCD.clear()
        return value
    }

    /**
     * Reads a UIN from the hardware (the LCD is cleared after)
     * @return the UIN or null if the operation was aborted
     */
    fun readUIN(): Int? {
        val formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm")
        val prompt = LocalDateTime.now().format(formatter) + "UIN:"
        return readInt(prompt, UIN_SIZE)
    }

    /**
     * Reads a PIN from the hardware (the LCD is cleared after)
     * @return the PIN or null if the operation was aborted
     */
    fun readPIN(prompt: String): Int? = readInt(prompt, PIN_SIZE, hide = true)

    /**
     * Waits for a key to be pressed and returns its value.
     * If no key is pressed before timeout, null is returned
     */
    fun waitKey(timeout: Duration): Char? {
        requireInit()
        val key = KBD.waitKey(timeout.inWholeMilliseconds)
        return if (key == KBD.NONE) null else key
    }

    /**
     * Clears the display and writes the given message
     */
    fun write(message: String) {
        requireInit()
        if (message.length > LCD.COLUMNS * LCD.LINES)
            throw InvalidParameterException("Message too long")

        LCD.clear()
        val nOfLines = ceil(message.length.toDouble() / LCD.COLUMNS).toInt()
        repeat(nOfLines) {
            LCD.cursor(line = it, column = 0)
            LCD.write(message.substring(it * LCD.COLUMNS).take(LCD.COLUMNS))
            if (it == nOfLines - 1 && message.length % LCD.COLUMNS == 0) LCD.cursor(line = it + 1, column = 0)
        }
    }

    /**
     * Displays the given user's info
     */
    fun displayUserInfo(user: User) {
        LCD.clear()
        LCD.write(user.name)
        if (user.message != null) {
            LCD.cursor(line = 1, column = 0)
            LCD.write(user.message)
        }
    }

    /**
     * Clears the LCD, displays the given message for the specified [Duration] and clears the LCD
     */
    fun displayAndClear(message: String, duration: Duration) {
        requireInit()

        write(message)
        Time.sleep(duration.inWholeMilliseconds)
        LCD.clear()
    }
}
