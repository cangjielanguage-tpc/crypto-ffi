// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha384cj.*
import stdx.encoding.hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(SHA384_DIGEST_LENGTH, repeat: 0)
    var str: String = ""   
    try {
        sha384(str.toArray(), md)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

