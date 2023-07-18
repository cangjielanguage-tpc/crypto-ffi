// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import dsacj.*
from crypto4cj import utils.*

main() {  
    try {
        pemReadDsaPub("", false)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please provide the path of DSA public key file!")) {
            return -1
        }
        return 0
    }
    return -2
}


