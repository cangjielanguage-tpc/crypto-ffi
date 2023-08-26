// DEPENDENCE: ecpri.pem
// DEPENDENCE: ecpub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from crypto4cj import digestcj.*
from std import os.posix.*
from std import fs.*

main() {    
    var path: String = getcwd()  
    let pri = EC.readPriKeyfromFile("${path}/ecpri.pem")
    let pub = EC.readPubKeyfromFile("${path}/ecpub.pem")
    let datas: Array<UInt8> =  Digest.digest(DigestType.sha1, "1.2.0:08:00:27:2c:88:08".toUtf8Array())
    let sigRet: Array<UInt8> = EC.sign(datas, pri)
    println(sigRet)
    println(sigRet.size)
    EC.verify(datas, sigRet, pub)
    return 0
}

