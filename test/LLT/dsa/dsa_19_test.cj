// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dsacj.*
import crypto_ffi.utils.*

main() {  
    var data: Array<UInt8> = [1,2,3]
    try {
        dsaDoSign(data, "")
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please provide the path of DSA private key file!")) {
            return -1
        }
        return 0
    }
    return -2
}


