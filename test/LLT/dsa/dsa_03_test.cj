// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import dsacj.*
from std import os.posix.*
from std import fs.*

main() {  
    var path: String = getcwd()
    let dsa = dsaNew()
    dsaGenerateParameters(dsa, 1024)
    pemWriteDsaPara("${path}/dsa_03_test_params.pem", dsa, false)
    dsaGenerateKey(dsa)
    pemWriteDsaPri("${path}/dsa_03_test_pri.pem", dsa, false)
    pemWriteDsaPub("${path}/dsa_03_test_pub.pem", dsa, false)

    if(!File.exists("${path}/dsa_03_test_params.pem") ||
       !File.exists("${path}/dsa_03_test_pri.pem") ||
       !File.exists("${path}/dsa_03_test_pub.pem")) {
        return -1
    }
    return 0 
}


