// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 100)
    bnAddWord(pBNa, 212)
    var res = bnGetWord(pBNa)
    println(res)
    bnFree(pBNa)
    if(res != 312) {
        return -1
    }
    return 0
}

