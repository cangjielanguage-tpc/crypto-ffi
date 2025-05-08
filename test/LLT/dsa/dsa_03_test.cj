// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dsacj.*
import std.process.*
import std.fs.*

main() {  
    var path: String = Process.current.workingDirectory.toString()
    let dsa = dsaNew()
    dsaGenerateParameters(dsa, 1024)
    pemWriteDsaPara("${path}/dsa_03_test_params.pem", dsa)
    dsaGenerateKey(dsa)
    pemWriteDsaPri("${path}/dsa_03_test_pri.pem", dsa)
    pemWriteDsaPub("${path}/dsa_03_test_pub.pem", dsa)

    if(!exists("${path}/dsa_03_test_params.pem") ||
       !exists("${path}/dsa_03_test_pri.pem") ||
       !exists("${path}/dsa_03_test_pub.pem")) {
        return -1
    }
    return 0 
}


