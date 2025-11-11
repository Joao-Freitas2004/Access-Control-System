package domain

import java.lang.IllegalStateException

class EnvVariableNotSetException(envName: String) : IllegalStateException("'$envName' environment variable not set")
