// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from cryptocj import utils.*

main() {  
    try {
        pemReadRsaPri("", false)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please provide the path of RSA private key file!")) {
            return -1
        }
        return 0
    }
    return -2
}


