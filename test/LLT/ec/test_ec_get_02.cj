// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.eccj.*
import crypto_ffi.utils.*

main() {    
    let us: Array<UInt8> = [0]
    let pubK: ECPublicKey = EC.setPublicKeyDER(CurvesId.NID_secp112r1, us)

    try {
        pubK.getPublicKeyDER()
    } catch(e: CryptoException) {
        if(!e.toString().contains("EC public key acquisition failed.")) {
            return -1
        }   
        return 0
    }

    return -2
}

