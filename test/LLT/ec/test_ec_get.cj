// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.eccj.*
import std.process.*
import std.fs.*

main() {    
    var path: String = Process.current.workingDirectory.toString()   
    var ec: ECPrivateKey = EC.generateKey(CurvesId.NID_sm2)
    ec.writePriKeyToFile("${path}/ecpri.pem")
    ec.writePubKeyToFile("${path}/ecpub.pem")
    let prider = ec.getPrivateKeyDER()
    let pubder = ec.getPublicKeyDER()
    let pri = ec.getPrivateKey()
    let pub = ec.getPublicKey()
    let (x,y,z) = ec.getCurveXYZ()
    let (p,a,b) = ec.getCurvePAB()
    println("prider ${prider.size}: ${prider}")
    println("pubder ${pubder.size}: ${pubder}")
    println("pri ${pri.size}:${pri}")
    println("pub ${pub.size}:${pub}")
    println("x ${x.size}: ${x}")
    println("y ${y.size}: ${y}")
    println("z ${z.size}: ${z}")
    println("p ${p.size}: ${p}")
    println("a ${a.size}: ${a}")
    println("b ${b.size}: ${b}")
    
    println(ec.getSize())

    return 0
}

