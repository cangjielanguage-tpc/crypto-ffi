// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import rsacj.*
from crypto4cj import utils.*
from std import os.posix.*
from std import fs.*

main() {    
    var path: String = getcwd()
    var pass: String = "12345678"

    try {
        RSA.readPriKeyfromFile("${path}/private.pem", password: pass)
    }catch(e: CryptoException){
        if(!e.toString().contains("The file does not exist")) {
            return -1
        }
        try {
            RSA.readPubKeyfromFile("${path}/public.pem")
        }catch(e: CryptoException){
            if(!e.toString().contains("The file does not exist")) {
                return -2
            }
            return 0
        }
    }
    
    return -5
}
