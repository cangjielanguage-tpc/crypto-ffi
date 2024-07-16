// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.dsacj.*
import std.os.posix.*
import std.fs.*

main() {  
    var path: String = getcwd()
    let dsa = dsaNew()
    dsaGenerateParameters(dsa, 1024)
    pemWriteDsaPara("${path}/dsa_03_test_params.pem", dsa)
    dsaGenerateKey(dsa)
    pemWriteDsaPri("${path}/dsa_03_test_pri.pem", dsa)
    pemWriteDsaPub("${path}/dsa_03_test_pub.pem", dsa)

    if(!File.exists("${path}/dsa_03_test_params.pem") ||
       !File.exists("${path}/dsa_03_test_pri.pem") ||
       !File.exists("${path}/dsa_03_test_pub.pem")) {
        return -1
    }
    return 0 
}


