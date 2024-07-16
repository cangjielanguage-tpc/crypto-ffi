// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.bignumcj.*
import std.collection.*
import crypto4cj.utils.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var str: String = ".;."
    try {
        bnHex2bn(pBNa, str)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Str is not a hexadecimal string")) {
            return -1
        }
        return 0
    }

    return -1
}

