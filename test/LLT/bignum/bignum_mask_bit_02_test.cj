// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.bignumcj.*
import std.collection.*
import std.convert.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 12345)   
    try {
        bnMaskBit(pBNa, -14)
    }catch(e: Exception) {
        //println(e.toString())
        if(!e.toString().contains("Masking failed")) {
            return -1
        }
        return 0
    }
    return -2
}

