// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import sha224cj.*
from std import convert.*
from encoding import hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(SHA224_DIGEST_LENGTH, item: 0)
    var buf: String = String(Array<Char>(SHA224_DIGEST_LENGTH * 2 + 1, item: '0'))
    var data1: String = "helloworld"
   
    // 初始化 
    var c = SHA256CTX()
    
    // 添加数据
    sha224Update(c, data1, Int32(data1.size))
    
    // 计算结果
    sha224Final(md, c)

    buf = toHexString(md)
    println(buf)
    
    if(buf != "b033d770602994efa135c5248af300d81567ad5b59cec4bccbf15bcc") {
        return -1
    }
    return 0
}
