// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import dsacj.*
from crypto4cj import utils.*
from std import os.posix.*

main() {  
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    let dsa = dsaNew()  
    dsaGenerateParameters(dsa, 512)
    dsaGenerateKey(dsa)
    var sign_string: SINCALLOC  = SINCALLOC(dsa)
    var res: SINSTR = dsaSign(DsaTypeId.NID_sha1, input_string, sign_string, dsa)
    
    var dsa_B = dsaNew()
    dsaGenerateParameters(dsa_B, 1024)
    dsaGenerateKey(dsa_B)

    try {
        dsaVerify(DsaTypeId.NID_sha1, input_string, res, dsa_B)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Verify error!")) {
            return -1
        }
        return 0
    }
  
    return -2
}


