// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import sha256cj.*
from std import convert.*
from encoding import hex.*

main() {   
    var data1: String = ""  
    var c = SHA256CTX()   
    try {
        sha256Update(c, data1)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    
    return -1
}
