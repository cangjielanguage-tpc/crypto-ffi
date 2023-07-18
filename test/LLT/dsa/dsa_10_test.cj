// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import dsacj.*
from crypto4cj import utils.*

main() {  
    var input_string: Array<UInt8> = []
    let dsa = dsaNew()
    dsaGenerateParameters(dsa, 1024)
    dsaGenerateKey(dsa)
    var res = SINSTR(unsafe { LibC.mallocCString("") }, 10)

    try {
        dsaVerify(DsaTypeId.NID_sha1, input_string, res, dsa)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The dgst cannot be empty!")) {
            return -1
        }
        return 0
    }    
    return 0 
}


