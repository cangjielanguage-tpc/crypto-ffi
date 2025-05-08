// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.sha224cj.*
import stdx.encoding.hex.*

main() {    

    var md: Array<UInt8> = Array<UInt8>(SHA224_DIGEST_LENGTH, repeat: 0)

    var result: String = String(Array<Rune>(SHA224_DIGEST_LENGTH * 2 + 1, repeat: r'0'))
    
    var str: String = "helloworld"
    sha224(str.toArray(), md)
    result = toHexString(md)
    println(result)
    if(result != "b033d770602994efa135c5248af300d81567ad5b59cec4bccbf15bcc") {
        return -1
    }
    return 0
}

