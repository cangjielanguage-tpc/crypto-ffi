// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.rsacj.*
import crypto4cj.utils.*
import std.process.*
import std.fs.*

main() {    
    var path: String = Process.current.workingDirectory.toString()
    var pass: String = "12345678"

    try {
        RSA.readPriKeyfromFile("${path}/private.pem", password: pass)
    }catch(e: CryptoException){
        if(!e.toString().contains("The file does not exist")) {
            return -1
        }
        try {
            RSA.readPubKeyfromFile("${path}/public.pem")
        }catch(e: CryptoException){
            if(!e.toString().contains("The file does not exist")) {
                return -2
            }
            return 0
        }
    }
    
    return -5
}
