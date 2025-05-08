// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.bignumcj.*
import std.collection.*

main() {    
    var ctx: CPointer<BN_CTX> = bnCtxNew()
    var r: CPointer<BIGNUM> = bnNew()
    var a: CPointer<BIGNUM> = bnNew()
    var p: CPointer<BIGNUM> = bnNew()
    bnSetWord(a, 11)
    bnSetWord(p, 5)
    bnExp(r, a, p, ctx)
    var res1 = bnGetWord(r)
    println(res1)
    bnFree(r)
    bnFree(a)
    bnFree(p)
    bnCtxFree(ctx)
    if(res1 != 161051) {
        return -1
    }
    return 0
}

