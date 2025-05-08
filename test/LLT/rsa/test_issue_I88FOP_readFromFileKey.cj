// DEPENDENCE: pkcs1_pri1.pem
// DEPENDENCE: pkcs1_pri2.pem
// DEPENDENCE: pkcs1_pub.pem
// DEPENDENCE: pkcs8_pri1.pem
// DEPENDENCE: pkcs8_pri2.pem
// DEPENDENCE: pkcs8_pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.rsacj.*
import std.process.*
import std.fs.*
import crypto_ffi.symmetrycj.*

main() {      
    var path: String = Process.current.workingDirectory.toString()  
    
    let priKey1: RSAPrivateKey = RSA.readPriKeyfromFile("${path}/pkcs1_pri1.pem")
    let prik1: Array<UInt8> = priKey1.getPrivateKey()

    let priKey2: RSAPrivateKey = RSA.readPriKeyfromFile("${path}/pkcs1_pri2.pem", password: "12345678")
    let prik2: Array<UInt8> = priKey2.getPrivateKey()

    let priKey3: RSAPrivateKey = RSA.readPriKeyfromFile("${path}/pkcs8_pri1.pem")
    let prik3: Array<UInt8> = priKey3.getPkcs8PrivateKey()

    let priKey4: RSAPrivateKey = RSA.readPriKeyfromFile("${path}/pkcs8_pri2.pem", password: "12345678")
    let prik4: Array<UInt8> = priKey4.getPkcs8PrivateKey()

    let pubKey1: RSAPublicKey = RSA.readPubKeyfromFile("${path}/pkcs1_pub.pem")
    let pubk1: Array<UInt8> = pubKey1.getPublicKey()

    let pubKey2: RSAPublicKey = RSA.readPkcs8PubKeyfromFile("${path}/pkcs8_pub.pem")
    let pubk2: Array<UInt8> = pubKey2.getPkcs8PublicKey()

    if(prik1 != prik2 || prik3 != prik4) {
        return -1
    }
    priKey1.free()
    priKey2.free()
    priKey3.free()
    priKey4.free()
    return 0
}
