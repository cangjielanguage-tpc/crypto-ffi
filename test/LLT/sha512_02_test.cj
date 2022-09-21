// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import sha512cj.*
from std import convert.*
from encoding import hex.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(SHA512_DIGEST_LENGTH, item: 0)
    var buf: String = String(Array<Char>(SHA512_DIGEST_LENGTH * 2 + 1, item: '0'))
    var data1: String = "helloworld"
   
    // 初始化 
    var c = SHA512CTX()
    
    // 添加数据
    sha512Update(c, data1, Int32(data1.size))
    
    // 计算结果
    sha512Final(md, c)

    buf = toHexString(md)
    println(buf)
    
    if(buf != "1594244d52f2d8c12b142bb61f47bc2eaf503d6d9ca8480cae9fcf112f66e4967dc5e8fa98285e36db8af1b8ffa8b84cb15e0fbcf836c3deb803c13f37659a60") {
        return -1
    }
    return 0
}
