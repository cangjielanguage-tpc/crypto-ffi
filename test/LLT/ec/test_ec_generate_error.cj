// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.eccj.*
import crypto4cj.utils.*

main() {    
    try {
        EC.generateKey(CurvesId.NID_undef)
    }catch(e: CryptoException) {
        if(!e.toString().contains("EC generate key error")) {
            return -1
        }
        return 0
    }

    return -2
}
