const val INTERVAL = 100L

fun main() {
    HAL.init()

    // set bits from LSB to MSB
    repeat(8) {
        HAL.setBits(1 shl it)
        Thread.sleep(INTERVAL)
    }

    // clear bits from LSB to MSB
    repeat(8) {
        HAL.clrBits(1 shl it)
        Thread.sleep(INTERVAL)
    }

    // set all bits
    HAL.writeBits(mask = 0b11111111, value = 0b11111111)
    Thread.sleep(INTERVAL * 5)

    // set 4 LSB bits
    HAL.writeBits(mask = 0b11111111, value = 0b00001111)
    Thread.sleep(INTERVAL * 5)

    // set bits specified by the switches
    while (true) {
        val input = HAL.readBits(0b11111111)
        HAL.writeBits(mask = 0b11111111, value = input)
        Thread.sleep(10)
    }
}
