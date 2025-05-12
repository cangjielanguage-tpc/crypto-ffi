// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dhcj.*
import crypto_ffi.utils.*

main() {  

    var d1: DH = dhNew()
    
    try {
        d1 = pemReadDHparams("")
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please set the file path.")) {
            return -1
        }
        return 0
    }
    
    return -2
}


