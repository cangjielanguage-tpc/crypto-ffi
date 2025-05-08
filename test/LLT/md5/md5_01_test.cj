// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.md5cj.*
import stdx.encoding.hex.*

main() {    
    //存储md5的hex结果
    var md: Array<UInt8> = Array<UInt8>(16, repeat: 0)
    //存储hex对应的字符串结果
    var result: String = String(Array<Rune>(33, repeat: r'0'))
    
    var str: String = "helloworld"
    md5(str.toArray(), md)
    result = md5HexToString(md)
    println(result)
    if(result != "fc5e038d38a57032085441e7fe7010b0") {
        return -1
    }
    return 0
}

