// DEPENDENCE: dh_params_08.txt
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dhcj.*
import crypto_ffi.utils.*
import stdx.encoding.base64.*
import std.process.*

main() {  
    var path: String = Process.current.workingDirectory.toString()
    var d1: DH = dhNew()
    
    try {
        d1 = pemReadDHparams("${path}/dh_params_08.txt")
    }catch(e: CryptoException) {
        if(!e.toString().contains("The end of the file name is .pem")) {
            return -1
        }
        return 0
    }
    
    return -2
}


