// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import hmaccj.*
from encoding import hex.*
from crypto4cj import utils.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.Md5
    var key: Array<UInt8> = "test1280".toUtf8Array()
    var data: Array<UInt8> = "0123456789ABCDEF".toUtf8Array()
    var md: Array<UInt8> = Array<UInt8>(12, item: 0)
    let hmac = HMACCJ()
    hmac.hmacInit(key, algorithm)
    hmac.hmacUpdate(data)
    
    try {
        hmac.hmacFinal(md)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The md size should be ${algorithm.getBits()}.")) {
            return -1
        }
        return 0
    }
    return -2
}

