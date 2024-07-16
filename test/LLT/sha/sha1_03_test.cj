// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.sha1cj.*
import std.convert.*
import encoding.hex.*

main() {   
    var data1: Array<UInt8> = "".toArray()
    var c = SHACTX()   
    try {
        sha1Update(c, data1)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    
    return -1
}
