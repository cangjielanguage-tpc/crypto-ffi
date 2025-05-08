// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dsacj.*
import std.process.*
import crypto_ffi.utils.*

main() {  
    var path: String = Process.current.workingDirectory.toString()
    var path_01_pri = "${path}/dsa_test_009_pri.pem"
    var dsa_01 = dsaNew()
   
    try {
        pemWriteDsaPri(path_01_pri, dsa_01)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please set the dsa key parameters first!")) {
            return -1
        }
        return 0
    }
    return -2 
}


