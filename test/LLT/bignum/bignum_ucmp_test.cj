// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var pBNb: CPointer<BIGNUM> = bnNew()
    var pBNr: CPointer<BIGNUM> = bnNew()
    var pBNd: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 1)
    bnSetWord(pBNb, 2)
    bnSetWord(pBNr, 2)
    bnSetWord(pBNd, 12)
    var res = bnUcmp(pBNa, pBNb)
    var res2 = bnUcmp(pBNb, pBNr)
    var res3 = bnUcmp(pBNd, pBNr)
    println(res)
    println(res2)
    println(res3)
    bnFree(pBNa)
    bnFree(pBNb)
    bnFree(pBNr)
    bnFree(pBNd)
    if(res != -1 || res2 != 0 || res3 != 1) {
        return -1
    }
    return 0
}

