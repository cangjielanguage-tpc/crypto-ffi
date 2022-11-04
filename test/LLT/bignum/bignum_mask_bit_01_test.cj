// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import bignumcj.*
from std import collection.*
from std import format.*

main() {    
    var s: Int32 = 12345
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 12345)
    //println(s.format("#10b")) //0b11000000111001
    bnMaskBit(pBNa, 5)
    var ret = bnGetWord(pBNa)
    //println(ret.format("#10b"))
    if(ret != 0b11001) {
        return -1
    }
    return 0
}

