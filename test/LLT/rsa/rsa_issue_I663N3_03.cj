// DEPENDENCE: rsa_issue_I663N3_pri_03.txt
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from cryptocj import utils.*
from std import os.posix.*

main() {
    var path: String = getcwd()
    var path_01_pri = "${path}/rsa_issue_I663N3_pri_03.txt"
    var rsa_01 = rsaNew()
    
    try {
        pemWriteRsaPri(path_01_pri, rsa_01, true)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The end of the file name is .pem")) {
            return -1
        }
        return 0
    }
    return -2
}