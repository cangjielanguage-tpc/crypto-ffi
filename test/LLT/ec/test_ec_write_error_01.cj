// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.eccj.*
import crypto_ffi.symmetrycj.*
import crypto_ffi.utils.*
import std.process.*
import std.fs.*

main() {    
    var path: String = Process.current.workingDirectory.toString()  
    var ec: ECPrivateKey = EC.generateKey(CurvesId.NID_sm2)
    try {
        ec.writePriKeyToFile("${path}/ecpri.pem", enc: DES.desEde3Ofb, password: "123")
    }catch(e: CryptoException) {
        if(!e.toString().contains("Password length must be at least 4")) {
            return -1
        }
        return 0
    }

    return -2
}
