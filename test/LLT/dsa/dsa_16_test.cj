// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.dsacj.*
import crypto4cj.utils.*

main() {  
    try {
        pemReadDsaPri("")
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please provide the path of DSA private key file!")) {
            return -1
        }
        return 0
    }
    return -2
}


