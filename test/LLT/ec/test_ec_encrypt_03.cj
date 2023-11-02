// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*

main() {   
    var ecprib: ECPrivateKey = EC.generateKey(CurvesId.NID_sm2)
    let ecpubder: Array<UInt8> = ecprib.getPublicKeyDER()
    let ecpub: ECPublicKey = EC.setPublicKeyDER(CurvesId.NID_sm2, ecpubder)
    let data: Array<UInt8> = "hello world nihao cangjie".toArray()
    println("data: ${data}")

    let encrypt: Array<UInt8> = EC.encrypt(data, ecpub)
    println("encrypt ${encrypt.size}: ${encrypt}")

    // let decrypt: Array<UInt8> = EC.decrypt(encrypt, ecprib)
    // println("decrypt: ${decrypt}")

    // if(decrypt != data) {
    //     return -1
    // }

    return 0
}

