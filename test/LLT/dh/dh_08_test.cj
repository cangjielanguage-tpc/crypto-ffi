// DEPENDENCE: dh_params_08.txt
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import dhcj.*
from crypto4cj import utils.*
from encoding import base64.*
from std import os.posix.*

main() {  
    var path: String = getcwd()
    var d1: DH = dhNew()
    
    try {
        d1 = pemReadDHparams("${path}/dh_params_08.txt")
    }catch(e: CryptoException) {
        if(!e.toString().contains("The end of the file name is .pem")) {
            return -1
        }
        return 0
    }
    
    return -2
}


