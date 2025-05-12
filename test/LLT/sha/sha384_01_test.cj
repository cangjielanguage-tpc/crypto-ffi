// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha384cj.*
import stdx.encoding.hex.*

main() {    

    var md: Array<UInt8> = Array<UInt8>(SHA384_DIGEST_LENGTH, repeat: 0)

    var result: String = String(Array<Rune>(SHA384_DIGEST_LENGTH * 2 + 1, repeat: r'0'))
    
    var str: String = "helloworld"
    sha384(str.toArray(), md)
    result = toHexString(md)
    println(result)
    if(result != "97982a5b1414b9078103a1c008c4e3526c27b41cdbcf80790560a40f2a9bf2ed4427ab1428789915ed4b3dc07c454bd9") {
        return -1
    }
    return 0
}

