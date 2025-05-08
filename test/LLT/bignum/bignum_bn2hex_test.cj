// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.bignumcj.*
import std.collection.*

main() {    
    var a: CPointer<BIGNUM> = bnNew()
    bnSetWord(a, 67)
    var s: String = ""
    s = bnBn2hex(a)
    //println(s)
    if(s != "43") {
        return -1
    }
    return 0
}

