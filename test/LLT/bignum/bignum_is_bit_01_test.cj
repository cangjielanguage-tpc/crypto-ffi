// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*
from std import format.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 12345)
    //println(s.format("#10b")) //0b11000000111001
    bnSetBit(pBNa, 13)
    var ret1 = bnIsBit(pBNa, 13)
    var ret2 = bnIsBit(pBNa, 2)
    if(ret1 != true || ret2 != false) {
        return -1
    }
    return 0
}

