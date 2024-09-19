// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.sha256cj.*
import encoding.hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(19, repeat: 0) 
    var str: String = "helloworld"
    try {
        sha256(str.toArray(), md)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return 0
}

