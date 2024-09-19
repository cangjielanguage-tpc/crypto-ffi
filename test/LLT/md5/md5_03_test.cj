// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.md5cj.*
import std.convert.*
import encoding.hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(15, repeat: 0)
    var data1: Array<UInt8> = "微信运动".toArray()
   
    var c = MD5CTX()
    
    md5Update(c, data1)
    
    try {
        md5Final(md, c)
    }catch (e: Exception) {
        println(e.toString())
        return 0
    }

    return -1
}
