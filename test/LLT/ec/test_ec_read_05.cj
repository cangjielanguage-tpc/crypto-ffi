// DEPENDENCE: ecpub2.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.eccj.*
import crypto_ffi.utils.*
import std.process.*
import std.fs.*

main() {    
    var path: String = Process.current.workingDirectory.toString() 
    try {
        EC.readPubKeyfromFile("${path}/ecpri6.pem")
    }catch(e: CryptoException) {
        if(!e.toString().contains("The file does not exist")) {
            return -2
        } 
        return 0
    }

    return -3
}

