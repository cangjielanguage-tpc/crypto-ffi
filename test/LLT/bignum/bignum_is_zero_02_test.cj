// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.bignumcj.*
import std.collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 1)
    var res = bnIsZero(pBNa)
    println(res)
    bnFree(pBNa)
    if(!res) {
        return 0
    }
    return -1
}

