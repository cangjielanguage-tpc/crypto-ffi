// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var ctx: CPointer<BN_CTX> = bnCtxNew()
    var r: CPointer<BIGNUM> = bnNew()
    var m: CPointer<BIGNUM> = bnNew()
    var d: CPointer<BIGNUM> = bnNew()
    bnSetWord(m, 11)
    bnSetWord(d, 3)
    bnNnmod(r, m, d, ctx)
    var res1 = bnGetWord(r)
    println(res1)
    bnFree(r)
    bnFree(m)
    bnFree(d)
    bnCtxFree(ctx)
    if(res1 != 2) {
        return -1
    }
    return 0
}

