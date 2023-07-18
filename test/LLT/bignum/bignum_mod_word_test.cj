// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 200)
    var res = bnModWord(pBNa, 12)
    println(res)
    bnFree(pBNa)
    if(res != 8) {
        return -1
    }
    return 0
}

