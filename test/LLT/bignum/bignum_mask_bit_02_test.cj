// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import bignumcj.*
from std import collection.*
from std import format.*

main() {    
    var s: Int32 = 12345
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 12345)   
    try {
        bnMaskBit(pBNa, -14)
    }catch(e: Exception) {
        //println(e.toString())
        if(!e.toString().contains("Masking failed")) {
            return -1
        }
        return 0
    }
    return -2
}

