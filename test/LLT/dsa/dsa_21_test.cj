// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dsacj.*
from cryptocj import utils.*

main() {  
    var data: Array<UInt8> = []
    var dsasin: DSASIG = DSASIG()
    try {
        dsaDoVerify(data, dsasin, "", false)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The dgst cannot be empty!")) {
            return -1
        }
        return 0
    }
    return -2
}


