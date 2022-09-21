// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import sha384cj.*
from encoding import hex.*

main() {    

    var md: Array<UInt8> = Array<UInt8>(SHA384_DIGEST_LENGTH, item: 0)

    var result: String = String(Array<Char>(SHA384_DIGEST_LENGTH * 2 + 1, item: '0'))
    
    var str: String = "helloworld"
    sha384(str, Int32(str.size), md)
    result = toHexString(md)
    println(result)
    if(result != "97982a5b1414b9078103a1c008c4e3526c27b41cdbcf80790560a40f2a9bf2ed4427ab1428789915ed4b3dc07c454bd9") {
        return -1
    }
    return 0
}

