// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha256cj.*
import std.convert.*
import stdx.encoding.hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(SHA256_DIGEST_LENGTH, repeat: 0)
    var buf: String = String(Array<Rune>(SHA256_DIGEST_LENGTH * 2 + 1, repeat: r'0'))
    var data1: Array<UInt8> = "helloworld".toArray()
   
    // 初始化 
    var c = SHA256CTX()
    
    // 添加数据
    sha256Update(c, data1)
    
    // 计算结果
    sha256Final(md, c)

    buf = toHexString(md)
    println(buf)
    
    if(buf != "936a185caaa266bb9cbe981e9e05cb78cd732b0b3280eb944412bb6f8f8f07af") {
        return -1
    }
    return 0
}
