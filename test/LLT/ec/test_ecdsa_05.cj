// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from crypto4cj import digestcj.*

main() {    

    var ecpr: ECPrivateKey = EC.generateKey(CurvesId.NID_secp112r1)
    var ecpub: ECPublicKey = EC.setPublicKeyDER(ecpr.getCurveName(), ecpr.getPublicKeyDER())
    let datas: Array<UInt8> =  Digest.digest(DigestType.sha1, "1.2.0:08:00:27:2c:88:08".toUtf8Array())
    let sigRet: Array<UInt8> = EC.sign(datas, ecpr)
    println(sigRet)
    println(sigRet.size)
    EC.verify(datas, sigRet, ecpub)
    return 0
}

