// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import dsacj.*
from crypto4cj import utils.*

main() {  
    var input_string: Array<UInt8> = []
    let dsa = dsaNew()
    dsaGenerateParameters(dsa, 1024)
    dsaGenerateKey(dsa)
    var sign_string: SINCALLOC = SINCALLOC(dsa)
    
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


