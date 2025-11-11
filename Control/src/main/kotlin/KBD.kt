import isel.leic.utils.Time
import utils.toMask
import kotlin.time.Duration.Companion.milliseconds

object KBD {
    const val NONE: Char = 0.toChar()

    private const val ACK_MASK = 1 shl ACK_BIT
    private const val DVAL_MASK = 1 shl DVAL_BIT
    private val KEY_MASK = KEY_BITS.toMask()

    private val DELAY = 10.milliseconds

    private var init = false

    private val keys = mapOf(
        0b0000 to '1',
        0b0001 to '4',
        0b0010 to '7',
        0b0011 to '*',
        0b0100 to '2',
        0b0101 to '5',
        0b0110 to '8',
        0b0111 to '0',
        0b1000 to '3',
        0b1001 to '6',
        0b1010 to '9',
        0b1011 to '#',
    )

    /**
     * Initializes this object (this also initializes [HAL])
     */
    fun init() {
        if (!init) {
            HAL.init()
            HAL.clrBits(ACK_MASK)
            init = true
        }
    }

    private fun requireInit() {
        if (!init) throw IllegalStateException("KBD not initialized")
    }

    private fun sendAck() {
        HAL.setBits(ACK_MASK)
        while (HAL.isBit(DVAL_MASK)) {
            Time.sleep(DELAY.inWholeMilliseconds)
        }
        HAL.clrBits(ACK_MASK)
    }

    /**
     * Returns the pressed key or [NONE] if no key is being pressed
     */
    fun getKey(): Char {
        requireInit()

        val data = HAL.readBits(DVAL_MASK or KEY_MASK)

        val dVal = (data and DVAL_MASK) != 0
        if (!dVal) return NONE

        val keyData = data and KEY_MASK
        val key = keys[keyData] ?: throw IllegalStateException("Invalid key data (${keyData.toString(2)})")

        sendAck()

        return key
    }

    /**
     * Waits for a key to be pressed and returns its value.
     * If no key is pressed before timeout, [NONE] is returned
     */
    fun waitKey(timeout: Long): Char {
        requireInit()
        val endTime = Time.getTimeInMillis() + timeout
        while (true) {
            val key = getKey()
            if (key != NONE) return key
            val currTime = Time.getTimeInMillis()
            if (currTime >= endTime) break
            Time.sleep(DELAY.inWholeMilliseconds)
        }
        return NONE
    }
}
