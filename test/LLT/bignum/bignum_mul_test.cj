// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var ctx: CPointer<BN_CTX> = bnCtxNew()
    var pBNa: CPointer<BIGNUM> = bnNew()
    var pBNb: CPointer<BIGNUM> = bnNew()
    var pBNr: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 11)
    bnSetWord(pBNb, 2)
    bnMul(pBNr, pBNa, pBNb, ctx)
    var res = bnGetWord(pBNr)
    println(res)
    bnFree(pBNa)
    bnFree(pBNb)
    bnFree(pBNr)
    bnCtxFree(ctx)
    if(res != 22) {
        return -1
    }
    return 0
}

