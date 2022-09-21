// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import md5cj.*
from encoding import hex.*

main() {    
    //存储md5的hex结果
    var md: Array<UInt8> = Array<UInt8>(16, item: 0)
    //存储hex对应的字符串结果
    var result: String = String(Array<Char>(33, item: '0'))
    
    var str: String = "helloworld"
    var ret = md5(str, Int32(str.size), md)
    result = md5HexToString(md)
    println(result)
    if(result != "fc5e038d38a57032085441e7fe7010b0") {
        return -1
    }
    return 0
}

