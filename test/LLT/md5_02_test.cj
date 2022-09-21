// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import md5cj.*
from std import convert.*
from encoding import hex.*

main() {   
    var ret: Int32 = -1
    var md: Array<UInt8> = Array<UInt8>(MD5_DIGEST_LENGTH, item: 0)
    var buf: String = String(Array<Char>((MD5_DIGEST_LENGTH * 2 + 1), item: '0'))
    var data1: String = "微信运动"
    var data2: String = "helloworld2"
   
    // 初始化 
    var c = MD5CTX()
    
    // 添加数据
    md5Update(c, data1, Int32(data1.size))
    md5Update(c, data2, Int32(data2.size))
    
    // 计算结果
    cjMd5Final(md, c)

    buf = md5HexToString(md)
    println(buf)
    
    if(buf != "39064f955169198ebe6d1aec5949d45f") {
        return -1
    }
    return 0
}
