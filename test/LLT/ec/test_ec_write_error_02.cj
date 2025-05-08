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
        ec.writePriKeyToFile("${path}/ecpri.pem", enc: DES.desEcb, password: "12345678")
    }catch(e: CryptoException) {
        if(!e.toString().contains("PEM_write_bio_PrivateKey error")) {
            return -1
        }
        return 0
    }

    return -2
}
