// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.bignumcj.*
import std.collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 100)
    bnAddWord(pBNa, 212)
    var res = bnGetWord(pBNa)
    println(res)
    bnFree(pBNa)
    if(res != 312) {
        return -1
    }
    return 0
}

