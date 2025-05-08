// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.bignumcj.*
import std.collection.*
import crypto_ffi.utils.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var str: String = "ewe"
    
    try {
        bnDec2bn(pBNa, str)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Str is not a decimal string")) {
            return -1
        }
        return 0
    }

    return -2
}

