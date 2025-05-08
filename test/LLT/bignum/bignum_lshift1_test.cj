// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.bignumcj.*
import std.collection.*
import std.convert.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var pBNr: CPointer<BIGNUM> = bnNew()
    var s: Int32 = 123
    bnSetWord(pBNa, UInt64(s))
    //println(s.format("#10b")) //0b1111011
    bnLshift1(pBNr, pBNa)
    var ret = bnGetWord(pBNr)
    //println(ret)
    //println(ret.format("#10b"))
    if(ret != 0b11110110) {
        return -1     
    }
    return 0
}

