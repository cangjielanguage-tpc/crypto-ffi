// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.md5cj.*
import stdx.encoding.hex.*

main() { 
    // md5 加密数据为空   
    var md: Array<UInt8> = Array<UInt8>(10, repeat: 0)
    var str: String = "dadsdasd"
    
    try {
        md5(str.toArray(), md)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

