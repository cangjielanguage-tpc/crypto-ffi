// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import dsacj.*
from crypto4cj import utils.*

main() {  
    var data: Array<UInt8> = [1,2,3]
    try {
        dsaDoSign(data, "", false)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please provide the path of DSA private key file!")) {
            return -1
        }
        return 0
    }
    return -2
}


