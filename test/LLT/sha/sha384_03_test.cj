// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha384cj.*
import std.convert.*
import stdx.encoding.hex.*

main() {   
    var data1: Array<UInt8> = "".toArray()
    var c = SHA384CTX()   
    try {
        sha384Update(c, data1)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    
    return -1
}
