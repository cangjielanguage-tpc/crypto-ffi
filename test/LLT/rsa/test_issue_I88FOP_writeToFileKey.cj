// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.rsacj.*
import std.os.posix.*
import std.fs.*
import crypto4cj.symmetrycj.*

main() {      
    var path: String = getcwd()  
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
