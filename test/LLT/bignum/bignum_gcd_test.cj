// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var ctx: CPointer<BN_CTX> = bnCtxNew()
    var r: CPointer<BIGNUM> = bnNew()
    var a: CPointer<BIGNUM> = bnNew()
    var b: CPointer<BIGNUM> = bnNew()
    bnSetWord(a, 15)
    bnSetWord(b, 5)
    bnGcd(r, a, b, ctx)
    var res1 = bnGetWord(r)
    println(res1)
    bnFree(r)
    bnFree(a)
    bnFree(b)
    bnCtxFree(ctx)
    if(res1 != 5) {
        return -1
    }
    return 0
}

