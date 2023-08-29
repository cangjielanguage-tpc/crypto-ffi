// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from crypto4cj import symmetrycj.*
from crypto4cj import utils.*
from std import os.posix.*
from std import fs.*

main() {    
    var path: String = getcwd()  
    var ec: ECPrivateKey = EC.generateKey(CurvesId.NID_sm2)
    try {
        ec.writePriKeyToFile("${path}/ecpri.pem", enc: DES.desEde3Ofb, password: "123")
    }catch(e: CryptoException) {
        if(!e.toString().contains("Password length must be at least 4")) {
            return -1
        }
        return 0
    }

    return -2
}
