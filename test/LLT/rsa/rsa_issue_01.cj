// DEPENDENCE: rsa_issue_pri_01.txt
// DEPENDENCE: rsa_issue_pub_01.txt
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from cryptocj import utils.*
from std import os.posix.*

main() {
    var path: String = getcwd()
    var path_01_pri = "${path}/rsa_issue_pri_01.txt"
    var path_01_pub = "${path}/rsa_issue_pub_01.txt"

    try {
        pemReadRsaPri(path_01_pri, false)
    } catch (e: CryptoException) {
        if(!e.toString().contains("The end of the file name is .pem")) {
            return -1
        }
        return 0
    }

    try {
        pemReadRsaPub(path_01_pub, false, 0)
    } catch (e: CryptoException) {
        if(!e.toString().contains("The end of the file name is .pem")) {
            return -1
        }
        return 0
    }
    return -2
}