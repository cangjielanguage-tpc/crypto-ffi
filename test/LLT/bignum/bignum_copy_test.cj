// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var pBNb: CPointer<BIGNUM> = bnNew()
    var pBNc: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 11)
    bnSetWord(pBNb, 22)
    pBNc = bnCopy(pBNa, pBNb)
    var res = bnGetWord(pBNc)
    var res2 = bnGetWord(pBNa)
    println(res)
    println(res2)
    bnClear(pBNb)
    var res3 = bnGetWord(pBNb)
    println(res3)
    if(res != 22 || res != 22 || res3 != 0) {
        return -1
    }
    return 0
}

