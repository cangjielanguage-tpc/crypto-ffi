// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var ctx: CPointer<BN_CTX> = bnCtxNew()
    var dv: CPointer<BIGNUM> = bnNew()
    var rem: CPointer<BIGNUM> = bnNew()
    var m: CPointer<BIGNUM> = bnNew()
    var d: CPointer<BIGNUM> = bnNew()
    bnSetWord(m, 11)
    bnSetWord(d, 3)
    bnDiv(dv, rem, m, d, ctx)
    var res1 = bnGetWord(dv)
    var res2 = bnGetWord(rem)
    println(res1)
    println(res2)
    bnFree(dv)
    bnFree(rem)
    bnFree(m)
    bnFree(d)
    bnCtxFree(ctx)
    if(res1 != 3 && res2 != 2) {
        return -1
    }
    return 0
}

