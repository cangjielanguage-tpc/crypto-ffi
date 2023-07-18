// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var pBNb: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 11)
    pBNb = bnDup(pBNa)
    var res = bnGetWord(pBNb)
    println(res)
    if(res != 11) {
        return -1
    }
    bnClearFree(pBNa)
    bnClearFree(pBNb)
    return 0
}

