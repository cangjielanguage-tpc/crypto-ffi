// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.dsacj.*
import crypto4cj.utils.*

main() {  
    try {
        pemReadDsaPub("")
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please provide the path of DSA public key file!")) {
            return -1
        }
        return 0
    }
    return -2
}


