// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import bignumcj.*
from cryptocj import utils.*
from std import format.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var pBNr: CPointer<BIGNUM> = bnNew()
    var s: Int32 = 123
    bnSetWord(pBNa, UInt64(s))
    let n: Int32 = -2
    try {
        bnLshift(pBNr, pBNa, n)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Shift ${n} bit left failed!")) {
            return -1
        }
        return 0
    }
    return 0
}

