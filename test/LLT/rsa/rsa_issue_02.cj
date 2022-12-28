// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from cryptocj import utils.*

main() {
    var r: RSA = rsaNew()
    var bit: Int32 = -1

    try {    
        rsaGenerateKey(r, bit) 
    }catch(e: CryptoException) {
        if(!e.toString().contains("Bits should be greater than 0.")) {
            return -1
        }
        return 0
    }
    return -2
}