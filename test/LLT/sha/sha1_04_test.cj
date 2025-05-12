// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha1cj.*
import std.convert.*
import stdx.encoding.hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(19, repeat: 0)
    var data1: Array<UInt8> = "helloworld".toArray()
    var c = SHACTX()
    sha1Update(c, data1)   
    try {
        sha1Final(md, c)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}
