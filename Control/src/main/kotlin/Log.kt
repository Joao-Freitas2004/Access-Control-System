import utils.getEnv
import java.time.LocalDateTime

object Log {
    private val logFile = FileAccess(getEnv(LOG_FILE_ENV_NAME))

    /**
     * Inserts a new access entry in the log file
     */
    fun logAccess(uin: Int, name: String) {
        val now = LocalDateTime.now()
        logFile.appendEntry(now, uin, name)
    }
}
