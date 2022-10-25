// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var pBNb: CPointer<BIGNUM> = bnNew()
    var pBNr: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 1)
    bnSetWord(pBNb, 2)
    bnSetWord(pBNr, 2)
    var res = bnCmp(pBNa, pBNb)
    var res2 = bnCmp(pBNb, pBNr)
    bnFree(pBNa)
    bnFree(pBNb)
    bnFree(pBNr)
    if(res != false || res2 != true) {
        return -1
    }
    return 0
}

