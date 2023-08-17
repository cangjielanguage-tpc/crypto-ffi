// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import rsacj.*
from crypto4cj import utils.*

main() {  
    let key = Array<UInt8>([1,2,3,4,5,6])
    //16384
    try {
        RSA.setPrivateKey(key)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Illegal RSA private key.")) {
            return -1
        }

        return 0

    }
    

    return -2
}

