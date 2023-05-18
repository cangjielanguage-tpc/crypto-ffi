// DEPENDENCE: rsa_issue_I663N3_pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from cryptocj import utils.*
from std import os.posix.*

main() {
    var path: String = getcwd()
    var path_01_pub = "${path}/rsa_issue_I663N3_pub.pem"
    
    try {
        pemReadRsaPub(path_01_pub, false, 1) 
    } catch (ex: CryptoException) {
        if(!ex.toString().contains("Please check the key")) {
            return -1
        }
        return 0
    }
    return -2
}