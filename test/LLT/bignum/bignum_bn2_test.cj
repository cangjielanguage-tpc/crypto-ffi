// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 42)
    var (to, res) = bnBn2bin(pBNa)
    //println(to)
    //println(res)
    bnFree(pBNa)
    if(to != "*" || res != 1) {
        return -1      
    }

    return 0
}

