// DEPENDENCE: pri3.pem
// DEPENDENCE: pub3.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import rsacj.*
from crypto4cj import utils.*
from std import os.posix.*
from std import fs.*

main() {    
    var path: String = getcwd()
    try {
        RSA.readPriKeyfromFile("${path}/pri3.pem")
    }catch(e: CryptoException) {
        if(!e.toString().contains("Illegal RSA Private key.")) {
            return -1
        }
        try {
            RSA.readPubKeyfromFile("${path}/pub3.pem")
        }catch(e: CryptoException) {
            if(!e.toString().contains("Illegal RSA Public key.")) {
                return -2
            }
        }
        return 0
    }


   
    return -5
}