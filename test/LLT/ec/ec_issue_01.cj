// DEPENDENCE: ec_pri.txt
// DEPENDENCE: ec_pub.txt
// DEPENDENCE: ec_para.txt
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from crypto4cj import utils.*
from encoding import hex.*
from std import os.posix.*

main() {  
    var path: String = getcwd() 
    
    var para: EC_GROUP = ecGroup() 
    try {
        para = pemReadEcPara("${path}/ec_para.txt")
    }catch(e: CryptoException) {
        if(!e.toString().contains("The end of the file name is .pem")) {
            return -1
        }
    }

    var keyPri: EC_KEY = ecKeyNew()

    try {
        keyPri = pemReadEcPri("${path}/ec_pri.txt")
    }catch(e: CryptoException) {
        if(!e.toString().contains("The end of the file name is .pem")) {
            return -1
        }
    }

    try {
        keyPri = pemReadEcPub("${path}/ec_para.txt")
    }catch(e: CryptoException) {
        if(!e.toString().contains("The end of the file name is .pem")) {
            return -1
        }
    }
    return 0 
}


