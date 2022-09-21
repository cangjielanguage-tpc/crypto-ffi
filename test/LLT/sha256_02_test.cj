// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import sha256cj.*
from std import convert.*
from encoding import hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(SHA256_DIGEST_LENGTH, item: 0)
    var buf: String = String(Array<Char>(SHA256_DIGEST_LENGTH * 2 + 1, item: '0'))
    var data1: String = "helloworld"
   
    // 初始化 
    var c = SHA256CTX()
    
    // 添加数据
    sha256Update(c, data1, Int32(data1.size))
    
    // 计算结果
    sha256Final(md, c)

    buf = toHexString(md)
    println(buf)
    
    if(buf != "936a185caaa266bb9cbe981e9e05cb78cd732b0b3280eb944412bb6f8f8f07af") {
        return -1
    }
    return 0
}
