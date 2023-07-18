// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var ctx: CPointer<BN_CTX> = bnCtxNew()
    var r: CPointer<BIGNUM> = bnNew()
    var a: CPointer<BIGNUM> = bnNew()
    bnSetWord(a, 11)
    bnSqr(r, a, ctx)
    var res1 = bnGetWord(r)
    println(res1)
    bnFree(r)
    bnFree(a)
    bnCtxFree(ctx)
    if(res1 != 121) {
        return -1
    }
    return 0
}

