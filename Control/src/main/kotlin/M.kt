object M {
    private const val MAINTENANCE_MASK = 1 shl MAINTENANCE_BIT

    /**
     * Initializes this object (this also initializes [HAL])
     */
    fun init() {
        HAL.init()
    }

    /**
     * Checks if the system is in maintenance mode
     * @return true if the system is in maintenance, false otherwise
     */
    fun isInMaintenance() = HAL.isBit(MAINTENANCE_MASK)
}
