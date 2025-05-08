// DEPENDENCE: dsa_05_test_pri.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dsacj.*
import crypto_ffi.utils.*
import std.collection.*
import std.process.*

main() {  
    var path: String = Process.current.workingDirectory.toString()
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    
    try {
        dsaDoSign(input_string, "${path}/dsa_05_test_pri.pem")
    }catch(e: CryptoException) {
        if(!e.toString().contains("Invalid dsa private key file!")) {
            return -1
        }
        return 0
    }
    return -2 
}


