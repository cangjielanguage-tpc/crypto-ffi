// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import eccj.*
from cryptocj import utils.*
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
    /* 根据选择的椭圆曲线生成密钥参数 group */
    group1 = ecGroupNewByCurveName(CurvesId.NID_sm2)
    group2 = ecGroupNewByCurveName(CurvesId.NID_sm2)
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

    try {
        pemWriteEcPub("${path}/ec_pub.txt", key1)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The end of the file name is .pem")) {
            return -1
        }
        try {
            pemWriteEcPri("${path}/ec_pub.txt", key1)
        }catch(e: CryptoException) {
            if(!e.toString().contains("The end of the file name is .pem")) {
                return -1
            }
            try {
                pemWriteEcPara("${path}/ec_para.txt", group1)
            }catch(e: CryptoException) {
                if(!e.toString().contains("The end of the file name is .pem")) {
                    return -1
                }
            }
        }
    }

    return 0 
}


