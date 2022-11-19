// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dsacj.*
from cryptocj import utils.*

main() {  
    var ret: Int32 = 0
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    let dsa = dsaNew()
    
    try {
        dsaGenerateParameters(dsa, 1)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Bits are between 512 and 1024 and are multiples of 64")) {
            return -1
        }
        return 0
    }

    return 0 
}


