// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var ctx: CPointer<BN_CTX> = bnCtxNew()
    var r: CPointer<BIGNUM> = bnNew()
    var a: CPointer<BIGNUM> = bnNew()
    var m: CPointer<BIGNUM> = bnNew()
    bnSetWord(a, 11)
    bnSetWord(m, 5)
    bnModSqr(r, a, m, ctx)
    var res1 = bnGetWord(r)
    println(res1)
    bnFree(r)
    bnFree(a)
    bnFree(m)
    bnCtxFree(ctx)
    if(res1 != 1) {
        return -1
    }
    return 0
}

