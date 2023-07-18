// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import sha512cj.*
from encoding import hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(19, item: 0) 
    var str: String = "helloworld"
    try {
        sha512(str.toUtf8Array(), md)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return 0
}

