// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from crypto4cj import utils.*
from encoding import hex.*
from std import os.posix.*

main() {
    var key1 = ecKeyNew()
    var key2 = ecKeyNew()
    var group1 = ecGroup()
    var group2 = ecGroup()
    var size: Int32 = 0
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
        pemWriteEcPub("", key1)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please provide the path of EC public key file!")) {
            return -1
        }
        try {
            pemWriteEcPri("", key1)
        }catch(e: CryptoException) {
            if(!e.toString().contains("Please provide the path of EC private key file!")) {
                return -1
            }
            try {
                pemWriteEcPara("", group1)
            }catch(e: CryptoException) {
                if(!e.toString().contains("Please provide the path of EC parameter key file!")) {
                    return -1
                }
            }
        }
    }

    return 0
}
