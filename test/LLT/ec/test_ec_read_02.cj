// DEPENDENCE: ecpri2.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from crypto4cj import utils.*
from std import os.posix.*
from std import fs.*

main() {    
    var path: String = getcwd() 

    try {
        EC.readPriKeyfromFile("${path}/ecpri2.pem")
    }catch(e: CryptoException) {
        if(!e.toString().contains("Illegal EC Private key DER.")) {
            return -1
        }
        return 0
    }
    return -3
}

