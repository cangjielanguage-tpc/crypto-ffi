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
    var len = dsaSize(dsa)

    var data: Array<UInt8> = [1,2,3,4,5]
   
    try {
        ret = dsaVerify(DsaTypeId.NID_sha1, input_string, data, 23, dsa)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The dgst cannot be empty!")) {
            return -1
        }
        return 0
    }    
    return 0 
}


