// DEPENDENCE: pri.pem
// DEPENDENCE: pri2.pem
// DEPENDENCE: pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.rsacj.*
import std.process.*
import std.fs.*

main() {    
    var path: String = Process.current.workingDirectory.toString()
    var pass: String = "12345678"
    var prik: RSAPrivateKey = RSA.readPriKeyfromFile("${path}/pri.pem", password: pass)
    let priKey: Array<UInt8> = prik.getPrivateKey()
    println("priKey: ${priKey}")

    let n: Array<UInt8> = prik.getN()
    let e: Array<UInt8> = prik.getE()
    let d: Array<UInt8> = prik.getD()
    let p: Array<UInt8> = prik.getP()
    let q: Array<UInt8> = prik.getQ()
    let dmp: Array<UInt8> = prik.getDmp()
    let dmq: Array<UInt8> = prik.getDmq()
    let iqmp: Array<UInt8> = prik.getIqmp()
    println(n)
    println(e)
    println(d)
    println(p)
    println(q)
    println(dmp)
    println(dmq)
    println(iqmp)

    var pubk: RSAPublicKey = RSA.readPubKeyfromFile("${path}/pub.pem")
    let pubKey: Array<UInt8> = pubk.getPublicKey()
    println("pubKey: ${pubKey}")
    let n1: Array<UInt8> = pubk.getN()
    let e1: Array<UInt8> = pubk.getE()
    println(n1)
    println(e1)
    
    var prik2: RSAPrivateKey = RSA.readPriKeyfromFile("${path}/pri2.pem")
    let priKey2: Array<UInt8> = prik2.getPrivateKey()
    println("priKey2: ${priKey2}")

    pubk.free()
    prik.free()
    prik2.free()
    if(n1 != n || e1 != e) {
        return -1     
    }
    return 0
}
