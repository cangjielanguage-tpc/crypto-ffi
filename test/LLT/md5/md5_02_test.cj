// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.md5cj.*
import std.convert.*
import stdx.encoding.hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(MD5_DIGEST_LENGTH, repeat: 0)
    var buf: String = String(Array<Rune>((MD5_DIGEST_LENGTH * 2 + 1), repeat: r'0'))
    var data1: Array<UInt8> = "微信运动".toArray()
    var data2: Array<UInt8> = "helloworld2".toArray()
   
    // 初始化 
    var c = MD5CTX()
    
    // 添加数据
    md5Update(c, data1)
    md5Update(c, data2)
    
    // 计算结果
    md5Final(md, c)

    buf = md5HexToString(md)
    println(buf)
    
    if(buf != "a41778e31fbf2c25f66c527e18cca675") {
        return -1
    }
    return 0
}
