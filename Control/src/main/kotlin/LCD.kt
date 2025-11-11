import SerialEmitter.Destination
import isel.leic.utils.Time

object LCD {
    const val COLUMNS = 16
    const val LINES = 2

    private var init = false

    private fun writeNibble(rs: Boolean, data: Int) {
        val d = (data shl 1) or (if (rs) 1 else 0)
        SerialEmitter.send(Destination.LCD, d)
        Time.sleep(1)
    }

    private fun writeByte(rs: Boolean, data: Int) {
        writeNibble(rs, data shr 4)
        writeNibble(rs, data)
    }

    private fun writeCMD(data: Int) {
        writeByte(rs = false, data)
    }

    private fun writeDATA(data: Int) {
        writeByte(rs = true, data)
    }

    /**
     * Initializes the [LCD] (this also initializes [HAL] and [SerialEmitter])
     */
    fun init() {
        if (!init) {
            HAL.init()
            SerialEmitter.init()

            Time.sleep(15)
            writeNibble(rs = false, 0b0011) // 0 0 1 1
            Time.sleep(5)
            writeNibble(rs = false, 0b0011) // 0 0 1 1
            Time.sleep(1)
            writeNibble(rs = false, 0b0011) // 0 0 1 1
            writeNibble(rs = false, 0b0010) // 0 0 1 0
            writeCMD(0b00101000) // 0 0 1 0 N F * *
            writeCMD(0b00001000) // 0 0 0 0 1 0 0 0
            writeCMD(0b00000001) // 0 0 0 0 0 0 0 1
            writeCMD(0b00000110) // 0 0 0 0 0 1 I/D S
            writeCMD(0b00001111) // 0 0 0 0 1 D C B

            init = true
        }
    }

    private fun requireInit() {
        if (!init) throw IllegalStateException("LCD not initialized")
    }

    /**
     * Writes the given [Char] on the current position of the LCD
     */
    fun write(c: Char) {
        requireInit()
        writeDATA(c.code)
    }

    /**
     * Writes the given [String] starting on the current position of the LCD
     */
    fun write(text: String) {
        requireInit()
        text.forEach(::write)
    }

    /**
     * Moves the cursor to the specified position on the LCD
     */
    fun cursor(line: Int, column: Int) {
        requireInit()
        val ddRamAddr = column + line * 0x40
        writeCMD(0b10000000 or ddRamAddr)
    }

    /**
     * Clears the LCD
     */
    fun clear() {
        requireInit()
        writeCMD(0b00000001)
    }
}
