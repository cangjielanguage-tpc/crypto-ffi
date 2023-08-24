// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from encoding import base64.*
from encoding import hex.*
from std import os.posix.*
from std import fs.*

main() {   
    let rs: Array<UInt8> = [48, 119, 2, 1, 1, 4, 32, 124, 41, 186, 242, 167, 102, 84, 38, 106, 151, 238, 132, 241, 90, 111, 25, 164, 160, 65, 100, 132, 107, 169, 142, 122, 92, 5, 106, 243, 201, 5, 108, 160, 10, 6, 8, 42, 129, 28, 207, 85, 1, 130, 45, 161, 68, 3, 66, 0, 4, 163, 93, 37, 113, 3, 181, 221, 214, 188, 220, 249, 131, 163, 57, 159, 31, 175, 8, 166, 88, 237, 118, 234, 179, 58, 59, 215, 66, 98, 91, 25, 74, 58, 212, 145, 82, 167, 193, 5, 145, 170, 199, 212, 190, 121, 178, 73, 11, 115, 32, 153, 54, 90, 126, 110, 210, 154, 91, 3, 164, 153, 165, 39, 226]
    let us: Array<UInt8> = [4, 163, 93, 37, 113, 3, 181, 221, 214, 188, 220, 249, 131, 163, 57, 159, 31, 175, 8, 166, 88, 237, 118, 234, 179, 58, 59, 215, 66, 98, 91, 25, 74, 58, 212, 145, 82, 167, 193, 5, 145, 170, 199, 212, 190, 121, 178, 73, 11, 115, 32, 153, 54, 90, 126, 110, 210, 154, 91, 3, 164, 153, 165, 39, 226]

    //println("pri${rs.size}: ${rs}")
    //println("pub ${us.size}: ${us}")

    let ecprib: ECPrivateKey = EC.setPrivateKeyDER(rs)
    let ecpub: ECPublicKey = EC.setPublicKeyDER(CurvesId.NID_sm2, us)
    
    println(ecprib.getCurveName().toString())
    println(ecpub.getCurveName().toString())
    
    println(ecprib.getPrivateKeyDER())
    println(ecprib.getPublicKeyDER())
    println(ecpub.getPublicKeyDER())
    println(ecprib.getPrivateKey())
    println(ecprib.getPublicKey())
    

    let data: Array<UInt8> = "hello world".toUtf8Array()
    //println("data: ${data}")

    let encrypt: Array<UInt8> = EC.encrypt(data, ecpub)
    //println("encrypt ${encrypt.size}: ${encrypt}")

    let decrypt: Array<UInt8> = EC.decrypt(encrypt, ecprib)
    //println("decrypt: ${decrypt}")

    if(ecprib.getPublicKeyDER() != ecpub.getPublicKeyDER()) {
        return -1
    }

    return 0
}

