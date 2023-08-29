// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from crypto4cj import utils.*
from crypto4cj import digestcj.*

main() {    
    var ecpr: ECPrivateKey = EC.generateKey(CurvesId.NID_sect113r1)
    var ecpub: ECPublicKey = EC.setPublicKeyDER(ecpr.getCurveName(), ecpr.getPublicKeyDER())
    let datas: Array<UInt8> =  Digest.digest(DigestType.sha1, "1.2.0:08:00:27:2c:88:08".toUtf8Array())
    let datas2: Array<UInt8> = Digest.digest(DigestType.sha1, "1.2.0:08:00:27:2c:88:08fsafa".toUtf8Array()) 
    try {
        EC.verify(datas2, datas, ecpub)
    }catch(e: CryptoException) {
        if(!e.toString().contains("rsa verify error")) {
            return -1
        }
        return 0
    }
    return -2
}

