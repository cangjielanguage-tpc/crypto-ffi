// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha1cj.*
import std.convert.*
import stdx.encoding.hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(SHA_DIGEST_LENGTH, repeat: 0)
    var buf: String = String(Array<Rune>(SHA_DIGEST_LENGTH * 2 + 1, repeat: r'0'))
    var data1: Array<UInt8> = "helloworld".toArray()
   
    // 初始化 
    var c = SHACTX()
    
    // 添加数据
    sha1Update(c, data1)
    
    // 计算结果
    sha1Final(md, c)

    buf = toHexString(md)
    println(buf)
    
    if(buf != "6adfb183a4a2c94a2f92dab5ade762a47889a5a1") {
        return -1
    }
    return 0
}
