// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import hmaccj.*
from encoding import hex.*
from crypto4cj import utils.*

main() { 
    var data: Array<UInt8> = "".toUtf8Array()
    let hmac = HMACCJ()

    try {
        hmac.hmacUpdate(data)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The data cannot be empty.")) {
            return -1
        }
        return 0
    }
    return -2
}
