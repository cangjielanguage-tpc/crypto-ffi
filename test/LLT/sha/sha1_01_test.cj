// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import sha1cj.*
from encoding import hex.*

main() {    

    var md: Array<UInt8> = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0)

    var result: String = String(Array<Char>(SHA_DIGEST_LENGTH * 2 + 1, item: '0'))
    
    var str: String = "helloworld"
    sha1(str.toUtf8Array(), md)
    result = toHexString(md)
    println(result)
    if(result != "6adfb183a4a2c94a2f92dab5ade762a47889a5a1") {
        return -1
    }
    return 0
}

