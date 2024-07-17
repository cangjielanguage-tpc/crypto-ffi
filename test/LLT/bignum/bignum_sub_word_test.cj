// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.bignumcj.*
import std.collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 200)
    bnSubWord(pBNa, 12)
    var res = bnGetWord(pBNa)
    println(res)
    bnFree(pBNa)
    if(res != 188) {
        return -1
    }
    return 0
}

