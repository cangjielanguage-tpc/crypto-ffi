// DEPENDENCE: ecpri.pem
// DEPENDENCE: ecpub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.eccj.*
import std.process.*
import std.fs.*

main() {    
    var path: String = Process.current.workingDirectory.toString()  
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

