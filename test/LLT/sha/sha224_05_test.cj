// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import sha224cj.*
from encoding import hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(SHA224_DIGEST_LENGTH, item: 0)
    var str: String = ""   
    try {
        sha224(str.toUtf8Array(), md)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

