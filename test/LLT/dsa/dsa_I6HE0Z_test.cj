// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dsacj.*
from std import os.posix.*
from cryptocj import utils.*

main() {  
    var path: String = getcwd()
    var path_01_pri = "${path}/dsa_test_009_pri.pem"
    var path_01_pub = "${path}/dsa_test_009_pub.pem"
    var path_01_para = "${path}/dsa_test_009_para.pem"
    var dsa_01 = dsaNew()
   
    try {
        pemWriteDsaPri(path_01_pri, dsa_01, true)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please set the dsa key parameters first!")) {
            return -1
        }
        return 0
    }
    return -2 
}


