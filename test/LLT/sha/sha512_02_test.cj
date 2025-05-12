// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha512cj.*
import std.convert.*
import stdx.encoding.hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(SHA512_DIGEST_LENGTH, repeat: 0)
    var buf: String = String(Array<Rune>(SHA512_DIGEST_LENGTH * 2 + 1, repeat: r'0'))
    var data1: Array<UInt8> = "helloworld".toArray()
   
    // 初始化 
    var c = SHA512CTX()
    
    // 添加数据
    sha512Update(c, data1)
    
    // 计算结果
    sha512Final(md, c)

    buf = toHexString(md)
    println(buf)
    
    if(buf != "1594244d52f2d8c12b142bb61f47bc2eaf503d6d9ca8480cae9fcf112f66e4967dc5e8fa98285e36db8af1b8ffa8b84cb15e0fbcf836c3deb803c13f37659a60") {
        return -1
    }
    return 0
}
