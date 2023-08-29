// DEPENDENCE: ecpub2.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from crypto4cj import utils.*
from std import os.posix.*
from std import fs.*

main() {    
    var path: String = getcwd() 
    try {
        EC.readPubKeyfromFile("${path}/ecpub6.pem")
    }catch(e: CryptoException) {
        if(!e.toString().contains("The file does not exist")) {
            return -2
        } 
        return 0
    }

    return -3
}

