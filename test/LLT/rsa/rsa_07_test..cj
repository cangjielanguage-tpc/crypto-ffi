// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from cryptocj import bignumcj.*
from cryptocj import utils.*
from encoding import hex.*
from std import collection.*
from std import unicode.*

main() {
    var r: RSA = rsaNew()
    var bit: Int32 = 1024

    var rst = rsaGenerateKey(r, bit) 

    let data: Array<UInt8> = Array<UInt8>(100 , item: 0)
    var signret: Array<UInt8> = Array<UInt8>(200, item: 0)
    for (i in 0..100) {
        data[i] = UInt8(i+1)
    }

    var datalen: UInt32 = 0
    var typ = NID_md5_sha1
    datalen = match (typ) {
        case NID_md5 => 55
        case NID_sha1 => 55 
        case NID_md5_sha1 => 36
    }

    var (ret, signlen) = rsaSign(typ, data, datalen, signret, r)
    if (ret == -1) {
        println("rsaSign error!")
        rsaFree(r)
        return -1
    }
    ret = rsaVerify(typ, data, datalen, signret, signlen, r)
    if (ret == -1) {
        println("rsaVerify error!")
        rsaFree(r)
        return -1
    }
    
    rsaFree(r)
    println("Test Ok!")
    return 0
}