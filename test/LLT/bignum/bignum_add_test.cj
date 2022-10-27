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
    bnAdd(pBNr, pBNa, pBNb)
    var res = bnGetWord(pBNr)
    var ret = bnBn2dec(pBNr)
    //println(ret)
    //println(res)
    bnFree(pBNa)
    bnFree(pBNb)
    bnFree(pBNr)
    if(res != 3) {
        return -1
    }
    return 0
}

