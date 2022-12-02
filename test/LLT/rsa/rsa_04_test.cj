// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from std import os.posix.*
from std import fs.*

main() {  
    var path: String = getcwd()
    var r: RSA = rsaNew()
    var bit: Int32 = 1024

    let ret = rsaGenerateKey(r, bit) 
    if (ret == 0) {
        return -1
    }
    println("${path}")

    pemWriteRsaPri("${path}/rsa_04_test_pri.pem", r, false)
    pemWriteRsaPub("${path}/rsa_04_test_pub.pem", r, false, 1)

    rsaFree(r)
    if(!File.exists("${path}/rsa_04_test_pri.pem") ||
       !File.exists("${path}/rsa_04_test_pub.pem")) {
        return -1
    }
    println("Test Ok!")
    return 0 
}


