import isel.leic.UsbPort

object HAL {
    private var init = false
    private var currOutput = 0b00000000

    private fun writeAndSave(value: Int) {
        UsbPort.write(value)
        currOutput = value
    }

    /**
     * Initializes this object
     */
    fun init() {
        if (!init) {
            writeAndSave(currOutput)
            init = true
        }
    }

    private fun requireInit() {
        if (!init) throw IllegalStateException("HAL not initialized")
    }

    /**
     * Checks if the specified bit has the logic value '1'
     */
    fun isBit(mask: Int): Boolean {
        requireInit()
        return UsbPort.read() and mask != 0
    }

    /**
     * Reads the value of the bits specified by [mask]
     */
    fun readBits(mask: Int): Int {
        requireInit()
        return UsbPort.read() and mask
    }

    /**
     * Writes [value] in the bits represented by [mask]
     */
    fun writeBits(mask: Int, value: Int) {
        requireInit()
        val newOutput = (currOutput and mask.inv()) or (mask and value)
        writeAndSave(value = newOutput)
    }

    /**
     * Sets the bits represented by [mask]
     */
    fun setBits(mask: Int) {
        requireInit()
        writeBits(mask = mask, value = 0b11111111)
    }

    /**
     * Clears the bits represented by [mask]
     */
    fun clrBits(mask: Int) {
        requireInit()
        writeBits(mask = mask, value = 0b00000000)
    }
}
