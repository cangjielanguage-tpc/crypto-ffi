// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import sha224cj.*
from std import convert.*
from encoding import hex.*

main() {   
    var data1: Array<UInt8> = "".toArray()
    var c = SHA224CTX()   
    try {
        sha224Update(c, data1)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    
    return -1
}
