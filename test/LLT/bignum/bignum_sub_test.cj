// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var pBNb: CPointer<BIGNUM> = bnNew()
    var pBNr: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 10)
    bnSetWord(pBNb, 2)
    bnSub(pBNr, pBNa, pBNb)
    var res = bnGetWord(pBNr)
    println(res)
    bnFree(pBNa)
    bnFree(pBNb)
    bnFree(pBNr)
    if(res != 8) {
        return -1
    }
    return 0
}

