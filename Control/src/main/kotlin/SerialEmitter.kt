import isel.leic.utils.Time

object SerialEmitter {
    enum class Destination { LCD, DOOR }

    private const val SCLK_MASK = 1 shl SCLK_BIT
    private const val LCD_SEL_MASK = 1 shl LCD_SEL_BIT
    private const val SDC_SEL_MASK = 1 shl SDC_SEL_BIT
    private const val SDX_MASK = 1 shl SDX_BIT
    private const val BUSY_MASK = 1 shl BUSY_BIT

    private const val DATA_SIZE = 5
    private const val SCLCK_PERIOD = 1L // in millis
    private const val SCLCK_HALF_PERIOD = SCLCK_PERIOD / 2 // in millis

    private var init = false

    /**
     * Initializes this object (this also initializes [HAL])
     */
    fun init() {
        if (!init) {
            HAL.init()
            HAL.setBits(LCD_SEL_MASK or SDC_SEL_MASK)
            HAL.clrBits(SCLK_MASK)
            init = true
        }
    }

    private fun requireInit() {
        if (!init) throw IllegalStateException("SerialEmitter not initialized")
    }

    private fun tickClock() {
        HAL.setBits(SCLK_MASK)
        Time.sleep(SCLCK_HALF_PERIOD)
        HAL.clrBits(SCLK_MASK)
        Time.sleep(SCLCK_HALF_PERIOD)
    }

    /**
     * Sends the given data to the specified destination
     */
    fun send(addr: Destination, data: Int) {
        requireInit()
        val selMask = when (addr) {
            Destination.LCD -> LCD_SEL_MASK
            Destination.DOOR -> SDC_SEL_MASK
        }
        if (addr == Destination.DOOR) {
            while (isBusy()) {
                Time.sleep(10)
            }
        }
        HAL.clrBits(selMask)
        repeat(times = DATA_SIZE) {
            HAL.writeBits(mask = SDX_MASK, value = ((data shr it) shl SDX_BIT))
            tickClock()
        }
        HAL.setBits(selMask)
    }

    /**
     * Checks if the serial emitter is busy
     */
    fun isBusy(): Boolean {
        requireInit()
        return HAL.isBit(BUSY_MASK)
    }
}
