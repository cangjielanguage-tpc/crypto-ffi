// DEPENDENCE: rsa_issue_I663N3_pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from cryptocj import utils.*
from std import os.posix.*

main() {
    var path: String = getcwd()
    var path_01_pub = "${path}/rsa_issue_I663N3_pub.pem"

    var rsaRead_01 = pemReadRsaPub(path_01_pub, false, 1) 
    try {
        rsaCheckKey(rsaRead_01)
    } catch (ex: CryptoException) {
        if(!ex.toString().contains("Please check the public and private keys")) {
            return -1
        }
        return 0
    }
    return -2
}