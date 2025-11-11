import SerialEmitter.Destination
import isel.leic.utils.Time

object DoorMechanism {
    private const val INIT_VELOCITY = 15

    private var init = false

    /**
     * Initializes the door mechanism (this also initializes [SerialEmitter])
     */
    fun init() {
        if (!init) {
            SerialEmitter.init()
            init = true
            while (!finished()) {
                Time.sleep(50)
            }
            close(INIT_VELOCITY)
        }
    }

    private fun requireInit() {
        if (!init) throw IllegalStateException("DoorMechanism not initialized")
    }

    private fun requireFinished() {
        if (!finished()) throw IllegalStateException("Previous command not finished")
    }

    /**
     * Opens the door
     * @param velocity the velocity of the door (0-15)
     */
    fun open(velocity: Int) {
        requireInit()
        requireFinished()
        val data = (velocity shl 1) or 0b00001
        SerialEmitter.send(Destination.DOOR, data)
    }

    /**
     * Closes the door
     * @param velocity the velocity of the door (0-15)
     */
    fun close(velocity: Int) {
        requireInit()
        requireFinished()
        val data = velocity shl 1
        SerialEmitter.send(Destination.DOOR, data)
    }

    fun finished(): Boolean {
        requireInit()
        return !SerialEmitter.isBusy()
    }
}
