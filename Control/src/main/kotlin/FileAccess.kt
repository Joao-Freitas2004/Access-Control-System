import java.io.File

class FileAccess(pathname: String) {
    private val file = File(pathname)

    companion object {
        const val DELIMITER = ','
    }

    init {
        if (!file.exists()) file.createNewFile()
    }

    /**
     * Performs the given action for every entry of the file
     */
    fun useEntries(block: (List<String>) -> Unit) {
        file.useLines { lines ->
            lines.forEach {
                val columns = it.split(DELIMITER)
                block(columns)
            }
        }
    }

    /**
     * Appends an entry with the given values to the file
     */
    fun appendEntry(vararg columns: Any) {
        file.appendText(columns.joinToString(separator = DELIMITER.toString(), postfix = "\n"))
    }

    /**
     * Clears the file
     */
    fun clear() {
        file.writeText("")
    }
}
