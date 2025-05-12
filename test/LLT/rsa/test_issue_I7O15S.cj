// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.rsacj.*
import crypto_ffi.utils.*

main() {    
    //16384
    try {
        RSA.generateKey(500)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Low security level")) {
            return -1
        }
        try {
            RSA.generateKey(16385)
        }catch(e: CryptoException) {
            if(!e.toString().contains("Bits are too long.")) {
                return -3
            }
            return 0
        }
    }
    

    return -2
}

