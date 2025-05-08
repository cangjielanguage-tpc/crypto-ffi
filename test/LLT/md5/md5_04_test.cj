// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.md5cj.*
import stdx.encoding.hex.*

main() {
    // md5Update 加密数据为空
    var data1: Array<UInt8> = "" .toArray()
    var c = MD5CTX()     
    try {
        md5Update(c, data1)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    
    return -1
}

