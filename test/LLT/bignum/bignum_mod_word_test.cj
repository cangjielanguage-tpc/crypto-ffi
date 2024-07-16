// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.bignumcj.*
import std.collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 200)
    var res = bnModWord(pBNa, 12)
    println(res)
    bnFree(pBNa)
    if(res != 8) {
        return -1
    }
    return 0
}

