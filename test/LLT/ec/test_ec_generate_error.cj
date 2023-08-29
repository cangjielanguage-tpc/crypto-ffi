// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from crypto4cj import utils.*

main() {    
    try {
        EC.generateKey(CurvesId.NID_undef)
    }catch(e: CryptoException) {
        if(!e.toString().contains("EC generate key error")) {
            return -1
        }
        return 0
    }

    return -2
}
