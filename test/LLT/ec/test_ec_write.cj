// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.eccj.*
import crypto_ffi.symmetrycj.*
import std.process.*
import std.fs.*

main() {    
    var path: String = Process.current.workingDirectory.toString()  
    var ec: ECPrivateKey = EC.generateKey(CurvesId.NID_sm2)
    ec.writePriKeyToFile("${path}/ecpri.pem", enc: DES.desEde3Ofb, password: "12345678")
    ec.writePubKeyToFile("${path}/ecpub.pem")

    return 0
}
