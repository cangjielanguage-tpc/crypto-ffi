// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import sha1cj.*
from std import convert.*
from encoding import hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0)
    var buf: String = String(Array<Char>(SHA_DIGEST_LENGTH * 2 + 1, item: '0'))
    var data1: String = "helloworld"
   
    // 初始化 
    var c = SHACTX()
    
    // 添加数据
    sha1Update(c, data1, Int32(data1.size))
    
    // 计算结果
    sha1Final(md, c)

    buf = toHexString(md)
    println(buf)
    
    if(buf != "6adfb183a4a2c94a2f92dab5ade762a47889a5a1") {
        return -1
    }
    return 0
}
