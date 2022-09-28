// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import md5cj.*
from std import convert.*
from encoding import hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(15, item: 0)
    var data1: String = "微信运动"
   
    var c = MD5CTX()
    
    md5Update(c, data1, Int32(data1.size))
    
    try {
        md5Final(md, c)
    }catch (e: Exception) {
        println(e.toString())
        return 0
    }

    return -1
}
