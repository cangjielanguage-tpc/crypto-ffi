// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import md5cj.*
from std import convert.*
from encoding import hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(15, item: 0)
    var data1: Array<UInt8> = "微信运动".toArray()
   
    var c = MD5CTX()
    
    md5Update(c, data1)
    
    try {
        md5Final(md, c)
    }catch (e: Exception) {
        println(e.toString())
        return 0
    }

    return -1
}
