// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.hmaccj.*
import stdx.encoding.hex.*
import crypto_ffi.utils.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.Md5
    var key: Array<UInt8> = "".toArray()
    var data: Array<UInt8> = "0123456789ABCDEF".toArray()
    var md: Array<UInt8> = Array<UInt8>(16, repeat: 0)

    try {
        hmac(algorithm, key, data, md)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The key cannot be empty.")) {
            return -1
        }
        return 0
    }
    return -2
}

