// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha224cj.*
import stdx.encoding.hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(19, repeat: 0) 
    var str: String = "helloworld"
    try {
        sha224(str.toArray(), md)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return 0
}

