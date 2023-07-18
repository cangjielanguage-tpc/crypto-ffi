// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from crypto4cj import utils.*

main() {    
    var ctx: CPointer<BN_CTX> = bnCtxNew()
    var r: CPointer<BIGNUM> = bnNew()
    var a: CPointer<BIGNUM> = bnNew()
    var b: CPointer<BIGNUM> = bnNew()
    var m: CPointer<BIGNUM> = bnNew()
    bnSetWord(a, 11)
    bnSetWord(b, 5)
    bnSetWord(m, 0)
     
    try {
        bnModSub(r, a, b, m, ctx)
    }catch(e: CryptoException) {
        println(e.toString())
        if(!e.toString().contains("The m cannot be 0.")) {
            return -1
        }
        return 0
    }
    return -2
}

