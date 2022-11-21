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
    var sign_string: Array<UInt8> = Array<UInt8>(Int64(len), item: 0)
    var sig_len: UInt32 = 0
    
    try {
        dsaSign(DsaTypeId.NID_sha1, input_string, sign_string, dsa)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The dgst cannot be empty")) {
            return -1
        }
        return 0
    }
    return 0 
}


