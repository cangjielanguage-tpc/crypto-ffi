// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from crypto4cj import utils.*

main(){
    var ecprib: ECPrivateKey = EC.generateKey(CurvesId.NID_X9_62_prime192v1)

    let ecpubder: Array<UInt8> = ecprib.getPublicKeyDER()
    let ecpub: ECPublicKey = EC.setPublicKeyDER(CurvesId.NID_X9_62_prime192v1, ecpubder)

    let data: Array<UInt8> = "hello world nihao cangjie".toUtf8Array()
    let encrypt: Array<UInt8> = []

    try {
        EC.encrypt(data, ecpub)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The elliptical curve should be NID_sm2")) {
            return -1
        }
        try {
            EC.decrypt(encrypt, ecprib)
        }catch(e: CryptoException) {
            if(!e.toString().contains("The elliptical curve should be NID_sm2")) {
                return -4
            }
            return 0
        }
        return 0
    }

    return -2
}

