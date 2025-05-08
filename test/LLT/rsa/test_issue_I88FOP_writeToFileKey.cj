// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.rsacj.*
import std.process.*
import std.fs.*
import crypto_ffi.symmetrycj.*

main() {      
    var path: String = Process.current.workingDirectory.toString()  
    var rsa: RSAPrivateKey = RSA.generateKey(1024)

    rsa.writePubKeyToFile("${path}/pkcs1_pub.pem")
    rsa.writePkcs8PubKeyToFile("${path}/pkcs8_pub.pem")
    rsa.writePriKeyToFile("${path}/pkcs1_pri1.pem")
    rsa.writePkcs8PriKeyToFile("${path}/pkcs8_pri1.pem")
    rsa.writePriKeyToFile("${path}/pkcs1_pri2.pem",  enc: DES.desEde3Cbc, password:"12345678")
    rsa.writePkcs8PriKeyToFile("${path}/pkcs8_pri2.pem", enc: DES.desEde3Cbc, password:"12345678")
   
    rsa.free()
    return 0
}
