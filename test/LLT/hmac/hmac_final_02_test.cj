// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import hmaccj.*
from cryptocj import utils.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.MD5
    var key: Array<UInt8> = "".toUtf8Array()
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
