// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*
from std import format.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var s: Int32 = 123
    bnSetWord(pBNa, UInt64(s))

    try {
        bnClearBit(pBNa, -7)
    }catch(e: Exception) {
        if(!e.toString().contains("Clearing failed!")) {
            return -1
        }
        return 0
    }
    return -2
}

