import kotlin.time.Duration.Companion.seconds

// usbPort input
const val MAINTENANCE_BIT = 7
const val BUSY_BIT = 6
const val DVAL_BIT = 4
val KEY_BITS = 0..3

// usbPort output
const val ACK_BIT = 7
const val SCLK_BIT = 4
const val SDX_BIT = 3
const val SDC_SEL_BIT = 1
const val LCD_SEL_BIT = 0

const val USERS_FILE_ENV_NAME = "USERS_FILE"
const val LOG_FILE_ENV_NAME = "LOG_FILE"

const val UIN_SIZE = 3
const val PIN_SIZE = 4

val KEY_TIMEOUT = 5.seconds

const val DELETE_KEY = '*'

val USER_NAME_LENGTH_RANGE = 3..16

val MSG_LENGTH_RANGE = 3..16
