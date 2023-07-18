// DEPENDENCE: dsa_07_test_pri.pem
// DEPENDENCE: dsa_07_test_pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import dsacj.*
from crypto4cj import utils.*
from encoding import hex.*
from std import collection.*
from std import os.posix.*

main() {  
    let path: String = getcwd()
    let input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    
    let pri: DSA = pemReadDsaPri("${path}/dsa_07_test_pri.pem", false)
    let pub: DSA = pemReadDsaPub("${path}/dsa_07_test_pub.pem", false)
    var sign_string: SINCALLOC = SINCALLOC(pri)
    var res: SINSTR = dsaSign(DsaTypeId.NULL, input_string, sign_string, pri)
    try {
        dsaVerify(DsaTypeId.NULL, input_string, res, pub)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Verify error!")) {
            return -1
        }
        return 0
    }
    
    return -2
}


