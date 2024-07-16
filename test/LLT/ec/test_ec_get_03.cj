// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.eccj.*
import crypto4cj.utils.*

main() {    
    let us: Array<UInt8> = []
    try {
        EC.setPublicKeyDER(CurvesId.NID_secp112r1, us)
    } catch(e: CryptoException) {
        if(!e.toString().contains("Invalid public key DER")) {
            return -1
        }   
        return 0
    }

    return -2
}

