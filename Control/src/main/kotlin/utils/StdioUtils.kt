package utils

import FileAccess
import MSG_LENGTH_RANGE
import PIN_SIZE
import UIN_SIZE
import USER_NAME_LENGTH_RANGE

object StdioUtils {
    /**
     * Reads an [Int] value from the standard input
     * @param prompt the text to display on the standard output
     */
    fun readIntOrNull(prompt: String): Int? {
        print(prompt)
        return readln().toIntOrNull()
    }

    /**
     * Reads an [Int] value from the standard input
     * @param prompt the text to display on the standard output
     */
    fun readInt(prompt: String): Int {
        while (true) {
            return readIntOrNull(prompt) ?: continue
        }
    }

    /**
     * Reads an [Int] value in the specified range from the standard input
     * @return the value or null if the value read is not in the specified range
     */
    fun readIntInRangeOrNull(prompt: String, range: IntRange): Int? {
        val value = readIntOrNull(prompt) ?: return null
        if (value !in range) return null
        return value
    }

    /**
     * Reads a UIN from the standard input
     */
    fun readUIN(): Int {
        while (true) {
            val number = readInt("UIN: ")
            if (number in 0 until (10.pow(UIN_SIZE))) return number
        }
    }

    /**
     * Reads a PIN from the standard input
     */
    fun readPIN(): Int {
        while (true) {
            val number = readInt("PIN: ")
            if (number in 0 until (10.pow(PIN_SIZE))) return number
        }
    }

    /**
     * Reads a name from the standard input
     */
    fun readUserName(): String {
        while (true) {
            print("Name: ")
            val name = readln()
            if (name.length in USER_NAME_LENGTH_RANGE && !name.contains(FileAccess.DELIMITER)) return name
            println("Length must be in $USER_NAME_LENGTH_RANGE and cannot contain '${FileAccess.DELIMITER}'")
        }
    }

    /**
     * Reads a message from the standard input
     */
    fun readMessage(): String {
        while (true) {
            print("Message: ")
            val msg = readln()
            if (msg.length in MSG_LENGTH_RANGE && !msg.contains(FileAccess.DELIMITER)) return msg
            println("Length must be in $MSG_LENGTH_RANGE and cannot contain '${FileAccess.DELIMITER}'")
        }
    }
}
