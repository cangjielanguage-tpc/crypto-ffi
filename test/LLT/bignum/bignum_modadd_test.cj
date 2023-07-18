// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var ctx: CPointer<BN_CTX> = bnCtxNew()
    var r: CPointer<BIGNUM> = bnNew()
    var a: CPointer<BIGNUM> = bnNew()
    var b: CPointer<BIGNUM> = bnNew()
    var m: CPointer<BIGNUM> = bnNew()
    bnSetWord(a, 11)
    bnSetWord(b, 3)
    bnSetWord(m, 5)
    bnModAdd(r, a, b, m, ctx)
    var res1 = bnGetWord(r)
    println(res1)
    bnFree(r)
    bnFree(a)
    bnFree(b)
    bnFree(m)
    bnCtxFree(ctx)
    if(res1 != 4) {
        return -1
    }
    return 0
}

