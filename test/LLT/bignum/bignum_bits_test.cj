// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var pBNb: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 11)
    bnSetWord(pBNb, 222)
    var a = bnNumBits(pBNa)
    var b = bnNumBits(pBNb)
    println(a)
    println(b)
    if(a != 4 || b != 8) {
        return -1
    }
    bnFree(pBNa)
    bnFree(pBNb)
    return 0
}

