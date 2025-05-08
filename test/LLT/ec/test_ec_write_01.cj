// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.eccj.*
import crypto_ffi.utils.*
import std.process.*
import std.fs.*

main() {    
    var path: String = Process.current.workingDirectory.toString()  
    let us: Array<UInt8> = [4, 163, 93, 37, 113, 3, 181, 221, 214, 188, 220, 249, 131, 163, 57, 159, 31, 175, 8, 166, 88, 237, 118, 234, 179, 58, 59, 215, 66, 98, 91, 25, 74, 58, 212, 145, 82, 167, 193, 5, 145, 170, 199, 212, 190, 121, 178, 73, 11, 115, 32, 153, 54, 90, 126, 110, 210, 154, 91, 3, 164, 153, 165, 39, 226]
    let ecpub: ECPublicKey = EC.setPublicKeyDER(CurvesId.NID_sm2, us)
    ecpub.writePubKeyToFile("${path}/ecpub4.pem")

    return 0
}
