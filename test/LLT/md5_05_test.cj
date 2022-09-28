// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import md5cj.*
from std import convert.*
from encoding import hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(MD5_DIGEST_LENGTH, item: 0)
    var data1: String = "34fsdfsdf"
   
    var c = MD5CTX()
    try {
        md5Update(c, data1, Int32(-1))
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }

    return -1
}
