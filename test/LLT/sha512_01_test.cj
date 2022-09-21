// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import sha512cj.*
from encoding import hex.*

main() {    

    var md: Array<UInt8> = Array<UInt8>(SHA512_DIGEST_LENGTH, item: 0)

    var result: String = String(Array<Char>(SHA512_DIGEST_LENGTH * 2 + 1, item: '0'))
    
    var str: String = "helloworld"
    sha512(str, Int32(str.size), md)
    result = toHexString(md)
    println(result)
    if(result != "1594244d52f2d8c12b142bb61f47bc2eaf503d6d9ca8480cae9fcf112f66e4967dc5e8fa98285e36db8af1b8ffa8b84cb15e0fbcf836c3deb803c13f37659a60") {
        return -1
    }
    return 0
}

