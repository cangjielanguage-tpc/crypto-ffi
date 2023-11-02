// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import sha384cj.*
from std import convert.*
from encoding import hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(19, item: 0)
    var data1: Array<UInt8> = "helloworld".toArray()
    var c = SHA384CTX()
    sha384Update(c, data1)   
    try {
        sha384Final(md, c)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}
