// DEPENDENCE: pri2.pem
// DEPENDENCE: pri_I88FOP.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import rsacj.*
from std import os.posix.*
from std import fs.*
from net import tls.PrivateKey

main() {    
    var path: String = getcwd()
    var prik: RSAPrivateKey = RSA.readPriKeyfromFile("${path}/pri2.pem")
    let priKey: Array<UInt8> = prik.getPrivateKey()
    var prik1: RSAPrivateKey = RSA.setPrivateKey(priKey)
    let key1: Array<UInt8> = prik1.getPrivateKey()
    
    let data = File.readFrom("${path}/pri_I88FOP.pem")
    let privateKeyData = PrivateKey.decodeFromPem(String.fromUtf8(data)).encodeToDer().body
    var prik2: RSAPrivateKey = RSA.setPrivateKey(privateKeyData)
    let key8: Array<UInt8> = prik2.getPkcs8PrivateKey()

    if(key1 != priKey || key8 != privateKeyData) {
        return -1
    }
    prik.free()
    prik1.free()
    prik2.free()
    return 0

}
