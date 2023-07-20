// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import rsacj.*

main() {        
    var rsa: RSAPrivateKey = RSA.generateKey(1024) //随机生成密钥

    let n = rsa.getN()
    let e: Array<UInt8> = rsa.getE()
    let d: Array<UInt8> = rsa.getD()
    let p: Array<UInt8> = rsa.getP()
    let q: Array<UInt8> = rsa.getQ()
    let dmp: Array<UInt8> = rsa.getDmp()
    let dmq: Array<UInt8> = rsa.getDmq()
    let iqmp: Array<UInt8> = rsa.getIqmp()
    println("n: ${n}")
    println("e: ${e}")
    println("d: ${d}")
    println("p: ${p}")
    println("q: ${q}")
    println("dmp: ${dmp}")
    println("dmq: ${dmq}")
    println("iqmp: ${iqmp}")
    
    let priKey: Array<UInt8> = rsa.getPrivateKey()
    println("priKey: ${priKey}")
    let pubKey: Array<UInt8> = rsa.getPublicKey()
    println("pubKey: ${pubKey}")
    println("size: ${rsa.getSize()}")
    if(rsa.getSize() != 128) {
        return -1
    }   
    rsa.free()
    return 0
}
