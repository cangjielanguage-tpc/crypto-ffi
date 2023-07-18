// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var ctx: CPointer<BN_CTX> = bnCtxNew()
    var r: CPointer<BIGNUM> = bnNew()
    var a: CPointer<BIGNUM> = bnNew()
    var p: CPointer<BIGNUM> = bnNew()
    var m: CPointer<BIGNUM> = bnNew()
    bnSetWord(a, 11)
    bnSetWord(p, 5)
    bnSetWord(m, 5)
    bnModExp(r, a, p, m, ctx)
    var res1 = bnGetWord(r)
    println(res1)
    bnFree(r)
    bnFree(a)
    bnFree(p)
    bnFree(m)
    bnCtxFree(ctx)
    if(res1 != 1) {
        return -1
    }
    return 0
}

