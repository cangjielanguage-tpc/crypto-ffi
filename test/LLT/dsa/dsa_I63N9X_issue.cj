// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dsacj.*
from cryptocj import utils.*
from std import os.posix.*

main() {  
    var path: String = getcwd()
    var ret: Int32 = 0
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    let dsa = dsaNew()  
    dsaGenerateParameters(dsa, 512)
    dsaGenerateKey(dsa)
    var len = dsaSize(dsa)
    var sign_string: SINCALLOC  = SINCALLOC(dsa)
    var sig_len: UInt32 = 0
    var res: SINSTR = dsaSign(DsaTypeId.NID_sha1, input_string, sign_string, dsa)
    
    var dsa_B = dsaNew()
    dsaGenerateParameters(dsa_B, 1024)
    dsaGenerateKey(dsa_B)

    try {
        var res = dsaVerify(DsaTypeId.NID_sha1, input_string, res, dsa_B)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Verify error!")) {
            return -1
        }
        return 0
    }
  
    return -2
}


