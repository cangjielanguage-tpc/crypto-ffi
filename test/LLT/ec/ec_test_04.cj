// DEPENDENCE: ec_pri.pem
// DEPENDENCE: ec_pub.pem
// DEPENDENCE: ec_para.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import eccj.*
from encoding import hex.*
from std import os.posix.*

main() {  
    var path: String = getcwd() 
    var s: String = "e665c280cf27dacd1f1b6b053cb307f32ee32fd0"
    var dgst: Array<UInt8> = fromHexString(s).getOrThrow()
    var keyPri: EC_KEY = ecKeyNew()
    var ret: Int32 = 0
    
    // 从文件读取密钥参数
    var para: EC_GROUP = ecGroup()
    para = pemReadEcPara("${path}/ec_para.pem")
    
    // 从文件读取私钥
    keyPri = pemReadEcPri("${path}/ec_pri.pem")
    println(keyPri.getEcKey())

    // 获取ECC 密钥大小字节数
    let buf_len = ecdsaSize(keyPri)
    println(buf_len)

    //分配内存，buffer用来保存签名后的数据
    let sigbuf: SIN_MALLOC = SIN_MALLOC(buf_len)

    //签名
    let sin: SINSTR = ecdsaSign(dgst, sigbuf, keyPri)
    println(sin.getSinLen())
    println(sin.getArrayUtf8())

    // 从文件读取公钥
    var keyPub: EC_KEY = ecKeyNew()
    keyPub = pemReadEcPub("${path}/ec_pub.pem")
    println(keyPub.getEcKey())    

    // 验签
    ret = ecdsaVerify(dgst, sin, keyPub)
    println(ret)
    ecKeyFree(keyPri)
    ecKeyFree(keyPub)
    if(ret != 1) {
       return -1
    }
    return 0 
}


