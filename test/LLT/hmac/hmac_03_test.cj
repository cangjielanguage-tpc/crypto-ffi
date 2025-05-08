// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.hmaccj.*
import stdx.encoding.hex.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.Sha224
    var key: Array<UInt8> = "test1280".toArray()
    var data: Array<UInt8> = "0123456789ABCDEF".toArray()
    var md: Array<UInt8> = Array<UInt8>(28, repeat: 0)
 
    hmac(algorithm, key, data, md)

    if(toHexString(md) != "e72c400c02606686be2a8f7b75dd30234944ba55d7ac60953e848609") {
        return -1
    }
    return 0
}

