// DEPENDENCE: ecpri2.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.eccj.*
import crypto4cj.utils.*
import std.process.*
import std.fs.*

main() {    
    var path: String = Process.current.workingDirectory.toString() 

    try {
        EC.readPriKeyfromFile("${path}/ecpri2.pem")
    }catch(e: CryptoException) {
        if(!e.toString().contains("Illegal EC Private key DER.")) {
            return -1
        }
        return 0
    }
    return -3
}

