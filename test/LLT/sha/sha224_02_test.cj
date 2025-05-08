// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha224cj.*
import std.convert.*
import stdx.encoding.hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(SHA224_DIGEST_LENGTH, repeat: 0)
    var buf: String = String(Array<Rune>(SHA224_DIGEST_LENGTH * 2 + 1, repeat: r'0'))
    var data1: Array<UInt8> = "helloworld".toArray()
   
    // 初始化 
    var c = SHA224CTX()
    
    // 添加数据
    sha224Update(c, data1)
    
    // 计算结果
    sha224Final(md, c)

    buf = toHexString(md)
    println(buf)
    
    if(buf != "b033d770602994efa135c5248af300d81567ad5b59cec4bccbf15bcc") {
        return -1
    }
    return 0
}
