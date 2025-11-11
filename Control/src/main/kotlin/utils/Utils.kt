package utils

import domain.EnvVariableNotSetException
import kotlin.math.pow

/**
 * Gets the value of the specified environment variable
 * @param name the name of the environment variable
 * @throws EnvVariableNotSetException if the environment variable is not set
 */
fun getEnv(name: String): String = System.getenv(name) ?: throw EnvVariableNotSetException(name)

fun Int.pow(other: Int): Int = this.toDouble().pow(other).toInt()

fun IntRange.toMask(): Int = this.fold(0) { acc, i -> acc or (1 shl i) }
