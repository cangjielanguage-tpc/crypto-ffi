// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import md5cj.*
from encoding import hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(15, item: 0)    
    var str: String = "34fsdfsdf"

    try {
        md5(str, Int32(str.size), md)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    
    return -1
}

