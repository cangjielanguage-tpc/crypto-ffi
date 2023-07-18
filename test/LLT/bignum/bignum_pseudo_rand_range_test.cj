// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNr: CPointer<BIGNUM> = bnNew()
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 10)
    bnPseudoRandRange(pBNr, pBNa)
    var res = bnGetWord(pBNr)
    println(res)
    bnFree(pBNr)
    bnFree(pBNa)
    return 0
}

