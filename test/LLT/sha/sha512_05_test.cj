// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha512cj.*
import stdx.encoding.hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(SHA512_DIGEST_LENGTH, repeat: 0)
    var str: String = ""   
    try {
        sha512(str.toArray(), md)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

