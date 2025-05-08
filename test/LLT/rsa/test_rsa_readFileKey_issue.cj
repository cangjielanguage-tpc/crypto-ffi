// DEPENDENCE: pri3.pem
// DEPENDENCE: pub3.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.rsacj.*
import crypto_ffi.utils.*
import std.process.*
import std.fs.*

main() {    
    var path: String = Process.current.workingDirectory.toString()
    try {
        RSA.readPriKeyfromFile("${path}/pri3.pem")
    }catch(e: CryptoException) {
        if(!e.toString().contains("Illegal RSA Private key.")) {
            return -1
        }
        try {
            RSA.readPubKeyfromFile("${path}/pub3.pem")
        }catch(e: CryptoException) {
            if(!e.toString().contains("Illegal RSA Public key.")) {
                return -2
            }
        }
        return 0
    }


   
    return -5
}