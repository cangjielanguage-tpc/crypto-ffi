// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.bignumcj.*
import crypto4cj.utils.*
import std.collection.*

main() {    
    var pBNr: CPointer<BIGNUM> = bnNew()
    try {
        bnPseudoRand(pBNr, -1, -1, 0)
    }catch(e: CryptoException) {
        if (!e.toString().contains("Rand of bignum failed!")) {
            return -1
        }
        return 0
    }
    bnFree(pBNr)
    return -2
}

