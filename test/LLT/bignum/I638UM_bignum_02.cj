// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from crypto4cj import utils.*

main() {    
    var d: CPointer<BIGNUM> = bnNew()
    bnSetWord(d, 11)
    try {
        bnModWord(d, 0)     
    }catch(e: CryptoException) {
        println(e.toString())
        if(!e.toString().contains("The w cannot be 0.")) {
            return -1
        }
        return 0
    }
   
    return -2
}

