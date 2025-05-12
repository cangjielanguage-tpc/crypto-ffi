// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.bignumcj.*
import std.collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    pBNa = bnValueOne()
    var res = bnGetWord(pBNa)
    println(res)
    if(res != 1) {
        return -1
    }
    return 0
}

