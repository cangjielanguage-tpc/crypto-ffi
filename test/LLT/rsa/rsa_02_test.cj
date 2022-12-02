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

    let ret = rsaGenerateKey(r, bit) 

    var len: Int32
    var flen: Int32 
    var padding: Int32
    flen = rsaSize(r)

    let inside: Array<UInt8> = Array<UInt8>(Int64(flen) , item: 0)
    var out: Array<UInt8> = Array<UInt8>(Int64(flen * 2), item: 0)
    var outside: Array<UInt8> = Array<UInt8>(inside.size , item: 0)
    let c = RSA_NO_PADDING
    flen = c.getFlen(flen)
    for (i in 0..Int64(flen)) {
        inside[i] = UInt8(i)
    }
    len = rsaPrivateEncrypt(flen, inside, out, r, c)
    len = rsaPublicDecrypt(len, out, outside, r, c)
    if (outside[0..Int64(flen)].toString() != inside[0..Int64(flen)].toString()) {
        rsaFree(r)
        return -1
    }
    len = rsaPublicEncrypt(flen, inside, out, r, c)
    len = rsaPrivateDecrypt(len, out, outside, r, c)
    if (outside[0..Int64(flen)].toString() != inside[0..Int64(flen)].toString()) {
        rsaFree(r)
        return -1
    }
    rsaFree(r)
    println("Test Ok!")
    return 0
}