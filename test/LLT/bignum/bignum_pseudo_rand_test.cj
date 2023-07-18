// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNr: CPointer<BIGNUM> = bnNew()
    bnPseudoRand(pBNr, 8, -1, 0)
    let ret = bnBn2dec(pBNr)
    println(ret)
    bnFree(pBNr)
    return 0
}

