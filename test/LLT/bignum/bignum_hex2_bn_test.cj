// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.bignumcj.*
import std.collection.*
import std.convert.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var str: String = "ddadass3"
    bnHex2bn(pBNa, str)
    var ret = bnGetWord(pBNa)
    //println(ret)
    if(ret != 907994) { // 此处是和 c测结果对比
        return -1
    }

    return 0
}

