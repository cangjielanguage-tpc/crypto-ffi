// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import dhcj.*
from crypto4cj import utils.*

main() {  

    var d1: DH = dhNew()
    
    try {
        d1 = pemReadDHparams("")
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please set the file path.")) {
            return -1
        }
        return 0
    }
    
    return -2
}


