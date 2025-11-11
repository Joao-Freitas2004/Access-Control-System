private const val MESSAGE = "Hello, world!"

fun main() {
    LCD.init()
    repeat(MESSAGE.length) {
        LCD.write(MESSAGE[it])
        Thread.sleep(100)
    }
    repeat(2) { line ->
        repeat(16) { col ->
            LCD.cursor(line = line, column = col)
            Thread.sleep(100)
        }
    }
    LCD.clear()
}
