// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.hmaccj.*
import stdx.encoding.hex.*
import crypto_ffi.utils.*

main() { 
    var data: Array<UInt8> = "".toArray()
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
