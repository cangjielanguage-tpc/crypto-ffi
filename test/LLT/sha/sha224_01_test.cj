// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import sha224cj.*
from encoding import hex.*

main() {    

    var md: Array<UInt8> = Array<UInt8>(SHA224_DIGEST_LENGTH, item: 0)

    var result: String = String(Array<Char>(SHA224_DIGEST_LENGTH * 2 + 1, item: '0'))
    
    var str: String = "helloworld"
    sha224(str.toUtf8Array(), md)
    result = toHexString(md)
    println(result)
    if(result != "b033d770602994efa135c5248af300d81567ad5b59cec4bccbf15bcc") {
        return -1
    }
    return 0
}

