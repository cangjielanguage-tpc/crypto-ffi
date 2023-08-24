// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from encoding import base64.*
from std import os.posix.*
from std import fs.*

main() {    
    let rs: Array<UInt8> =[48, 119, 2, 1, 1, 4, 32, 47, 34, 136, 184, 2, 4, 84, 145, 114, 176, 159, 220, 130, 227, 228, 119, 250, 214, 149, 60, 177, 111, 74, 183, 149, 73, 30, 55, 147, 144, 169, 29, 160, 10, 6, 8, 42, 129, 28, 207, 85, 1, 130, 45, 161, 68, 3, 66, 0, 4, 151, 1, 176, 187, 1, 18, 218, 105, 56, 62, 24, 58, 51, 23, 162, 95, 93, 193, 14, 135, 1, 135, 214, 154, 226, 248, 253, 209, 13, 13, 154, 30, 151, 134, 40, 180, 69, 162, 125, 20, 1, 38, 232, 231, 235, 192, 36, 191, 182, 119, 121, 99, 128, 196, 162, 33, 51, 207, 142, 108, 69, 224, 148, 18]
    let priK: ECPrivateKey = EC.setPrivateKeyDER(rs)
    //let prider = priK.getPrivateKeyDER()
    let pubder = priK.getPublicKeyDER()
    //let pri = priK.getPrivateKey()
    let pub = priK.getPublicKey()
    let (x,y,z) = priK.getCurveXYZ()
    //println("prider ${prider.size}: ${prider}")
    //println("pubder ${pubder.size}: ${pubder}")
    //println("pub ${pub.size}: ${pub}")
    //println("pri ${pri.size}:${pri}")
    //println("x ${x.size}: ${x}")
    //println("y ${y.size}: ${y}")
    //println("z ${z.size}: ${z}")
    

    let us: Array<UInt8> = [4, 151, 1, 176, 187, 1, 18, 218, 105, 56, 62, 24, 58, 51, 23, 162, 95, 93, 193, 14, 135, 1, 135, 214, 154, 226, 248, 253, 209, 13, 13, 154, 30, 151, 134, 40, 180, 69, 162, 125, 20, 1, 38, 232, 231, 235, 192, 36, 191, 182, 119, 121, 99, 128, 196, 162, 33, 51, 207, 142, 108, 69, 224, 148, 18]
    let pubK: ECPublicKey = EC.setPublicKeyDER(CurvesId.NID_sm2, us)
    let pubder2 = pubK.getPublicKeyDER()
    let pub2 = pubK.getPublicKey()
    let (x1,y1,z1) = pubK.getCurveXYZ()
    //println(pubder2)
    //println(pub2)
    //println("x1 ${x1.size}: ${x1}")
    //println("y1 ${y1.size}: ${y1}")
    //println("z1 ${z1.size}: ${z1}")

    if(pubder != pubder2 ||
       x != x1 ||
       y != y1 ||
       z != z1 ||
       pub != pub2
       ) {
        return -1
    }

    return 0
}

