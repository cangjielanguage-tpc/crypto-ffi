// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.bignumcj.*
import std.convert.*
import crypto_ffi.utils.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var pBNr: CPointer<BIGNUM> = bnNew()
    let s: Int32 = 123
    bnSetWord(pBNa, UInt64(s))
    let n: Int32 = -2
    try {
        bnRshift(pBNr, pBNa, n)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Shift ${n} bit right failed!")) {
            return -1
        }
        return 0
    }
    return -2
}

