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

    var data: Array<UInt8> = [1,2,3]
    var sig_len: UInt32 = 0

    try {
        ret = dsaVerify(DsaTypeId.NID_sha1, input_string, data, 0, dsa)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Siglen should be the value after dsaSign!")) {
            return -1
        }
        return 0
    }    
    return 0 
}


