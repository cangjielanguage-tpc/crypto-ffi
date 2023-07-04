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
    dsaGenerateParameters(dsa, 1024)
    dsaGenerateKey(dsa)
    var sign_string: SINCALLOC = SINCALLOC(dsa)
    var res: SINSTR = SINSTR(unsafe { LibC.mallocCString("") }, 0) 
    try {
        dsaVerify(DsaTypeId.NID_sha1, input_string, res, dsa)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Verify error!")) {
            return -1
        }
        return 0
    }
    return -2 
}


