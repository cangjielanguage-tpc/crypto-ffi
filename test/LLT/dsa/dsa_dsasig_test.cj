// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.dsacj.*

main() {  
    var dsasin: DSASIG = DSASIG()
    if(dsasin.getDsaSign() != 0) {
        return -1
    }
    return 0 
}


