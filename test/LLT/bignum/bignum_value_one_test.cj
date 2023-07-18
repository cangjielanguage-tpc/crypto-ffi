// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    pBNa = bnValueOne()
    var res = bnGetWord(pBNa)
    println(res)
    if(res != 1) {
        return -1
    }
    return 0
}

