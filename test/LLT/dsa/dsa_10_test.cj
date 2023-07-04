// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dsacj.*
from cryptocj import utils.*

main() {  
    var ret: Int32 = 0
    var input_string: Array<UInt8> = []
    let dsa = dsaNew()
    dsaGenerateParameters(dsa, 1024)
    dsaGenerateKey(dsa)
    var res = SINSTR(unsafe { LibC.mallocCString("") }, 10)

    var data: CString = unsafe { LibC.mallocCString("W") }
   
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


