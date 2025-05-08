// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dsacj.*

main() {  
    var dsasin: DSASIG = DSASIG()
    if(dsasin.getDsaSign() != 0) {
        return -1
    }
    return 0 
}


