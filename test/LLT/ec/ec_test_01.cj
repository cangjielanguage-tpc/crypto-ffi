// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import eccj.*
from encoding import hex.*
from std import os.posix.*

main() {  
    var path: String = getcwd() 
    var key1 = ecKeyNew()
    var key2 = ecKeyNew()
    var group1 = ecGroup()
    var group2 = ecGroup()
    var pubkey1 = ecPoint(EC_GROUP(0))
    var pubkey2 = ecPoint(EC_GROUP(0))  
    var ret: Int32 = 0
    var nid: Int32 = 0
    var size: Int32 = 0
    var sig_len: Int32 = 0
    var i: Int32 = 0
    var crv_len: Int32 = 0
    println(key1.getEcKey())
    println(key2.getEcKey())

    /* 根据选择的椭圆曲线生成密钥参数 group */
    group1 = ecGroupNewByCurveName(CurvesId.NID_sm2)
    group2 = ecGroupNewByCurveName(CurvesId.NID_sm2)
    println(group1.getEcGroup())
    println(group2.getEcGroup())
    /* 设置密钥参数 */
    ecKeySetGroup(key1, group1)
    ecKeySetGroup(key2, group2)
    /* 生成密钥 */
    ecKeyGenerateKey(key1)
    ecKeyGenerateKey(key2)
    /* 检查密钥 */
    ecKeyCheckKey(key1)
    ecKeyCheckKey(key2)
    /* 获取密钥大小 */
    size = ecdsaSize(key1)
    println(size)
    println(ecParamstersPrint(key1))
    println(ecParamstersPrint(key2))
    println("-------------------")
    println(ecKeyPrint(key1))
    println(ecKeyPrint(key2))

    pemWriteEcPub("${path}/ec_pub.pem", key1)
    pemWriteEcPri("${path}/ec_pri.pem", key1)
    pemWriteEcPara("${path}/ec_para.pem", group1)

    var sigbuf = SIN_MALLOC(size)
    var s: String = "e665c280cf27dacd1f1b6b053cb307f32ee32fd0"
    var digest: Array<UInt8> = fromHexString(s).getOrThrow()
    println(digest)
    var sinret: SINSTR = ecdsaSign(digest, sigbuf, key1)
    ret = ecdsaVerify(digest, sinret, key1)
    println(ret)
    /* 获取对方公钥，不能直接引用 */
    pubkey2 = ecKeyGet0PublicKey(key2)
    pubkey1 = ecKeyGet0PublicKey(key1)
    println(pubkey1.getEcPoint())
    println(pubkey2.getEcPoint())
    /* 生成一方的共享密钥 */
    var (len1,sharekey1)= ecdhComputeKey(128, pubkey2, key1)
    var (len2,sharekey2)= ecdhComputeKey(128, pubkey1, key2)
    println(len1)
    println(len2)
    println(sharekey1)
    println(sharekey2)
    if(len1 != len2 || sharekey1 != sharekey2|| ret != 1) {
        return -1
    }
    return 0 
}


