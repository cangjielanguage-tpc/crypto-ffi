// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import hmaccj.*
from encoding import hex.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.Sha224
    var key: Array<UInt8> = "test1280".toUtf8Array()
    var data: Array<UInt8> = "0123456789ABCDEF".toUtf8Array()
    var md: Array<UInt8> = Array<UInt8>(28, item: 0)
 
    hmac(algorithm, key, data, md)

    if(toHexString(md) != "e72c400c02606686be2a8f7b75dd30234944ba55d7ac60953e848609") {
        return -1
    }
    return 0
}

