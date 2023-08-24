// DEPENDENCE: ecpri.pem
// DEPENDENCE: ecpub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from encoding import base64.*
from std import os.posix.*
from std import fs.*

main() {    
    var path: String = getcwd()  
    let pri = EC.readPriKeyfromFile("${path}/ecpri.pem")
    let pub = EC.readPubKeyfromFile("${path}/ecpub.pem")
    
    //println(pri.getPrivateKeyDER())
    //println(pri.getPublicKeyDER())
    //println(pub.getPublicKeyDER())

    if(pri.getPublicKeyDER() != pub.getPublicKeyDER()) {
        return -1
    }
    return 0
}

