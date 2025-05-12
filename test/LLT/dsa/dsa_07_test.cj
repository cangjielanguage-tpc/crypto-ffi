// DEPENDENCE: dsa_07_test_pri.pem
// DEPENDENCE: dsa_07_test_pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dsacj.*
import crypto_ffi.utils.*
import stdx.encoding.hex.*
import std.collection.*
import std.process.*

main() {  
    let path: String = Process.current.workingDirectory.toString()
    let input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    
    let pri: DSA = pemReadDsaPri("${path}/dsa_07_test_pri.pem")
    let pub: DSA = pemReadDsaPub("${path}/dsa_07_test_pub.pem")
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


