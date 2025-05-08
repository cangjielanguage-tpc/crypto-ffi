// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.hmaccj.*
import stdx.encoding.hex.*
import crypto_ffi.utils.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.Md5
    var key: Array<UInt8> = "test1280".toArray()
    var data: Array<UInt8> = "0123456789ABCDEF".toArray()
    var md: Array<UInt8> = Array<UInt8>(12, repeat: 0)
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

