import KBD.NONE

fun main() {
    KBD.init()

    while (true) {
        val key = KBD.waitKey(1000)
        if (key == NONE) continue
        print(key)
    }
}
