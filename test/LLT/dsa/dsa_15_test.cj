// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import dsacj.*
from crypto4cj import utils.*
from std import os.posix.*

main() {  
    var dsa: DSA = dsaNew()

    try {
        pemWriteDsaPara("", dsa, false)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please set the dsa key parameters first!")) {
            return -1
        }
        return 0
    }
    return -2
}


