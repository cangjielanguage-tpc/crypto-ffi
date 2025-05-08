// DEPENDENCE: dsa_06_test_pri.pem
// DEPENDENCE: dsa_06_test_pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dsacj.*
import std.process.*

main() {  
    let path: String = Process.current.workingDirectory.toString()
    var ret: Int32 = 0
    let input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    
    let pri: DSA = pemReadDsaPri("${path}/dsa_06_test_pri.pem")
    let pub: DSA = pemReadDsaPub("${path}/dsa_06_test_pub.pem")
    var sign_string: SINCALLOC  = SINCALLOC(pri)
    var res: SINSTR = dsaSign(DsaTypeId.NULL, input_string, sign_string, pri)
    ret = dsaVerify(DsaTypeId.NULL, input_string, res, pub)
    if(ret != 1) {
        return -1
    }
    return 0 
}


