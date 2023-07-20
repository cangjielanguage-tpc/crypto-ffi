// DEPENDENCE: pri.pem
// DEPENDENCE: pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import rsacj.*
from crypto4cj import digestcj.*
from std import os.posix.*
from std import fs.*

main() {   
    var path: String = getcwd() 
    var pass: String = "12345678"
    var prik: RSAPrivateKey = RSA.readPriKeyfromFile("${path}/pri.pem", password: pass)
    var pubk: RSAPublicKey = RSA.readPubKeyfromFile("${path}/pub.pem")
    let datas: Array<UInt8> = "1.2.0:08:00:27:2c:88:08".toUtf8Array()
    let ret: Array<UInt8> = Digest.digest(DigestType.sha224, datas)
    let sigRet: Array<UInt8> = RSA.sign(DigestType.sha224, ret, prik)
    println(sigRet)
    println(sigRet.size)
    RSA.verify(DigestType.sha224, ret, sigRet, pubk)
    return 0
}

