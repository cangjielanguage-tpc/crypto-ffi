// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from crypto4cj import utils.*

main() {    
    var ctx: CPointer<BN_CTX> = bnCtxNew()
    var dv: CPointer<BIGNUM> = bnNew()
    var rem: CPointer<BIGNUM> = bnNew()
    var m: CPointer<BIGNUM> = bnNew()
    var d: CPointer<BIGNUM> = bnNew()
    bnSetWord(m, 11)
    bnSetWord(d, 0)  
    try {
        bnDiv(dv, rem, m, d, ctx)
    }catch(e: CryptoException) {
        println(e.toString())
        if(!e.toString().contains("The d cannot be 0.")) {
            return -1
        }
        return 0
    }
    return -2
}

