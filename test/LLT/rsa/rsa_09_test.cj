// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from cryptocj import utils.*

main() {  
    try {
        pemReadRsaPub("", false, 1)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please provide the path of RSA public key file!")) {
            return -1
        }
        return 0
    }
    return -2
}


