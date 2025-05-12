// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha384cj.*
import std.convert.*
import stdx.encoding.hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(SHA384_DIGEST_LENGTH, repeat: 0)
    var buf: String = String(Array<Rune>(SHA384_DIGEST_LENGTH * 2 + 1, repeat: r'0'))
    var data1: Array<UInt8> = "helloworld".toArray()
   
    // 初始化 
    var c = SHA384CTX()
    
    // 添加数据
    sha384Update(c, data1)
    
    // 计算结果
    sha384Final(md, c)

    buf = toHexString(md)
    println(buf)
    
    if(buf != "97982a5b1414b9078103a1c008c4e3526c27b41cdbcf80790560a40f2a9bf2ed4427ab1428789915ed4b3dc07c454bd9") {
        return -1
    }
    return 0
}
