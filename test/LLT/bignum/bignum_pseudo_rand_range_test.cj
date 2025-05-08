// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.bignumcj.*
import std.collection.*

main() {    
    var pBNr: CPointer<BIGNUM> = bnNew()
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 10)
    bnPseudoRandRange(pBNr, pBNa)
    var res = bnGetWord(pBNr)
    println(res)
    bnFree(pBNr)
    bnFree(pBNa)
    return 0
}

