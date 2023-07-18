// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import md5cj.*
from encoding import hex.*

main() { 
    // md5 加密数据为空   
    var md: Array<UInt8> = Array<UInt8>(10, item: 0)
    var str: String = "dadsdasd"
    
    try {
        md5(str.toUtf8Array(), md)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

