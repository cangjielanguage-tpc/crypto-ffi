// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha1cj.*
import stdx.encoding.hex.*

main() {    

    var md: Array<UInt8> = Array<UInt8>(SHA_DIGEST_LENGTH, repeat: 0)

    var result: String = String(Array<Rune>(SHA_DIGEST_LENGTH * 2 + 1, repeat: r'0'))
    
    var str: String = "helloworld"
    sha1(str.toArray(), md)
    result = toHexString(md)
    println(result)
    if(result != "6adfb183a4a2c94a2f92dab5ade762a47889a5a1") {
        return -1
    }
    return 0
}

