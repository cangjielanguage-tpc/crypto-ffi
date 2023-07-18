// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from crypto4cj import utils.*
from std import collection.*

main() {    
    var pBNr: CPointer<BIGNUM> = bnNew()
    try {
        bnPseudoRand(pBNr, -1, -1, 0)
    }catch(e: CryptoException) {
        if (!e.toString().contains("Rand of bignum failed!")) {
            return -1
        }
        return 0
    }
    bnFree(pBNr)
    return -2
}

