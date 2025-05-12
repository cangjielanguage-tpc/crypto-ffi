// DEPENDENCE: ecpri.pem
// DEPENDENCE: ecpub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.eccj.*
import std.process.*
import std.fs.*

main() {    
    var path: String = Process.current.workingDirectory.toString()  
    let pri = EC.readPriKeyfromFile("${path}/ecpri.pem")
    let pub = EC.readPubKeyfromFile("${path}/ecpub.pem")
    let data: Array<UInt8> = "hello world nihao cangjie".toArray()
    println("data: ${data}")

    let encrypt: Array<UInt8> = EC.encrypt(data, pub)
    println("encrypt ${encrypt.size}: ${encrypt}")

    let decrypt: Array<UInt8> = EC.decrypt(encrypt, pri)
    println("decrypt: ${decrypt}")

    if(decrypt != data) {
        return -1
    }

    return 0
}

