// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 200)
    bnMulWord(pBNa, 12)
    var res = bnGetWord(pBNa)
    println(res)
    bnFree(pBNa)
    if(res != 2400) {
        return -1
    }
    return 0
}

