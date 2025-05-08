// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dsacj.*
import crypto_ffi.utils.*
import std.process.*

main() {  
    var path: String = Process.current.workingDirectory.toString()
    let dsa = dsaNew()
    dsaGenerateParameters(dsa, 1024)
    dsaGenerateKey(dsa)
    try {
        pemWriteDsaPara("${path}/dsaParams.txt", dsa)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The end of the file name is .pem")) {
            return -1
        }
        return 0
    }

    return -2
}


