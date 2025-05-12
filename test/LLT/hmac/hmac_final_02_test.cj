// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.hmaccj.*
import crypto_ffi.utils.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.Md5
    var key: Array<UInt8> = "".toArray()
    let hmac = HMACCJ()
    
    try {
        hmac.hmacInit(key, algorithm)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The key cannot be empty.")) {
            return -1
        }
        return 0
    }
    return -2
}
