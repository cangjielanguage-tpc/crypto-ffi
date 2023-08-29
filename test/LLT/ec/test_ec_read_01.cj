// DEPENDENCE: ecpri1.pem
// DEPENDENCE: ecpub1.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from std import os.posix.*
from std import fs.*

main() {    
    var path: String = getcwd()  
    let pri = EC.readPriKeyfromFile("${path}/ecpri1.pem", password: "12345678")
    let pub = EC.readPubKeyfromFile("${path}/ecpub1.pem")
    println(pub.getSize())
    if(pri.getPublicKeyDER() != pub.getPublicKeyDER()) {
        return -1
    }
    return 0
}

