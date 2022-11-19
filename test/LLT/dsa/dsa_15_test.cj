// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dsacj.*
from cryptocj import utils.*
from std import os.posix.*

main() {  
    var dsa: DSA = dsaNew()

    try {
        pemWriteDsaPara("", dsa, false)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please provide the path of DSA key parameter file!")) {
            return -1
        }
        return 0
    }
    return -2
}


