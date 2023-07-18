// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from crypto4cj import bignumcj.*
from encoding import hex.*

main() {
    var key1 = ecKeyNew()
    var ret: Int32 = 0
    var size: Int32 = 0

    /* 根据选择的椭圆曲线生成密钥 */
    key1 = ecKeyNewByCurveName(CurvesId.NID_sm2)

    /* 生成密钥 */
    ecKeyGenerateKey(key1)
    /* 检查密钥 */
    ecKeyCheckKey(key1)

    // 获取私钥
    var pri: CPointer<BIGNUM> = CPointer<BIGNUM>()
    pri = ecKeyGet0PrivateKey(key1)
    println(bnBn2hex(pri))

    // 获取密钥参数
    ecKeyGetGroup(key1)

    /* 获取密钥大小 */
    size = ecdsaSize(key1);

    var sigbuf = SIN_MALLOC(size)
    var s: String = "e665c280cf27dacd1f1b6b053cb307f32ee32fd0"
    var digest: Array<UInt8> = fromHexString(s).getOrThrow()
    println(digest)
    var sinret: SINSTR = ecdsaSign(digest, sigbuf, key1)
    ret = ecdsaVerify(digest, sinret, key1)
    println(ret)
  
    return 0 
}


