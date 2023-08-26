// DEPENDENCE: ecpri.pem
// DEPENDENCE: ecpub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from std import os.posix.*
from std import fs.*

main() {    
    var path: String = getcwd()  
    let pri = EC.readPriKeyfromFile("${path}/ecpri.pem")
    let pub = EC.readPubKeyfromFile("${path}/ecpub.pem")
    let data: Array<UInt8> = "hello world nihao cangjie".toUtf8Array()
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

