// DEPENDENCE: dsa_04_test_pri.pem
// DEPENDENCE: dsa_04_test_pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dsacj.*
import std.process.*

main() {  
    var ret: Int32 = 0
    var path: String = Process.current.workingDirectory.toString()
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    let dsaSin: DSASIG = dsaDoSign(input_string, "${path}/dsa_04_test_pri.pem")
    ret = dsaDoVerify(input_string, dsaSin, "${path}/dsa_04_test_pub.pem")
    if(ret != 1) {
        return -1
    }
    return 0 

}


