// DEPENDENCE: ecpri.pem
// DEPENDENCE: ecpub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.eccj.*
import crypto_ffi.digestcj.*
import std.process.*
import std.fs.*

main() {    
    var path: String = Process.current.workingDirectory.toString()  
    let pri = EC.readPriKeyfromFile("${path}/ecpri.pem")
    let pub = EC.readPubKeyfromFile("${path}/ecpub.pem")
    let datas: Array<UInt8> =  Digest.digest(DigestType.sha1, "1.2.0:08:00:27:2c:88:08".toArray())
    let sigRet: Array<UInt8> = EC.sign(datas, pri)
    println(sigRet)
    println(sigRet.size)
    EC.verify(datas, sigRet, pub)
    return 0
}

