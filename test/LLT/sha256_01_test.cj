// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import sha256cj.*
from encoding import hex.*

main() {    

    var md: Array<UInt8> = Array<UInt8>(SHA256_DIGEST_LENGTH, item: 0)

    var result: String = String(Array<Char>(SHA256_DIGEST_LENGTH * 2 + 1, item: '0'))
    
    var str: String = "helloworld"
    sha256(str, Int32(str.size), md)
    result = toHexString(md)
    println(result)
    if(result != "936a185caaa266bb9cbe981e9e05cb78cd732b0b3280eb944412bb6f8f8f07af") {
        return -1
    }
    return 0
}

