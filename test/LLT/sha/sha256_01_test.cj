// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha256cj.*
import stdx.encoding.hex.*

main() {    

    var md: Array<UInt8> = Array<UInt8>(SHA256_DIGEST_LENGTH, repeat: 0)

    var result: String = String(Array<Rune>(SHA256_DIGEST_LENGTH * 2 + 1, repeat: r'0'))
    
    var str: String = "helloworld"
    sha256(str.toArray(), md)
    result = toHexString(md)
    println(result)
    if(result != "936a185caaa266bb9cbe981e9e05cb78cd732b0b3280eb944412bb6f8f8f07af") {
        return -1
    }
    return 0
}

