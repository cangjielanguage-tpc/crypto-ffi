// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*
from crypto4cj import utils.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var str: String = "ewe"
    
    try {
        bnDec2bn(pBNa, str)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Str is not a decimal string")) {
            return -1
        }
        return 0
    }

    return -2
}

