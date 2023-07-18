// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var pBNb: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 11)
    bnSetWord(pBNb, 22)
    bnSwap(pBNa, pBNb)
    var a = bnGetWord(pBNa)
    var b = bnGetWord(pBNb)
    println(a)
    println(b)
    if(a != 22 || b != 11) {
        return -1
    }
    bnFree(pBNa)
    bnFree(pBNb)
    return 0
}

