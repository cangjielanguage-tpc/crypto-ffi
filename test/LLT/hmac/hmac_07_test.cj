// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import hmaccj.*
from encoding import hex.*
from crypto4cj import utils.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.Md5
    var key: Array<UInt8> = "".toUtf8Array()
    var data: Array<UInt8> = "0123456789ABCDEF".toUtf8Array()
    var md: Array<UInt8> = Array<UInt8>(16, item: 0)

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

