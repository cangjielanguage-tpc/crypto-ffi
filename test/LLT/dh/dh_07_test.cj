// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.dhcj.*
import crypto4cj.utils.*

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


