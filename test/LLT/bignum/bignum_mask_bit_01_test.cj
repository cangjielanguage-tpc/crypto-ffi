// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.bignumcj.*
import std.collection.*
import std.convert.*

main() {    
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

