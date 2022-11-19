// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dsacj.*
from cryptocj import utils.*

main() {  
    var ret: Int32 = 0
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90,45]
    let dsa = dsaNew()
    dsaGenerateParameters(dsa, 1024)
    dsaGenerateKey(dsa)
    var len = dsaSize(dsa)
    var sign_string: Array<UInt8> = Array<UInt8>(0, item: 0)
 
    try {
        dsaSign(DsaTypeId.NID_sha1, input_string, sign_string, dsa)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The sig length should be")) {
            return -1
        }
        return 0
    }
    return -2
}


