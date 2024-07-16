// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.bignumcj.*
import std.collection.*

main() {    
    var pBNr: CPointer<BIGNUM> = bnNew()
    bnPseudoRand(pBNr, 8, -1, 0)
    let ret = bnBn2dec(pBNr)
    println(ret)
    bnFree(pBNr)
    return 0
}

