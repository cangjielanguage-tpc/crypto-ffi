// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.dsacj.*
import crypto4cj.utils.*

main() {  
    let dsa = dsaNew()
    
    try {
        dsaGenerateParameters(dsa, 1)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Bits are between 512 and 1024 and are multiples of 64")) {
            return -1
        }
        return 0
    }

    return 0 
}


