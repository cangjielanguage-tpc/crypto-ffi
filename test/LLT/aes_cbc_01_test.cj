// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import aescj.*
from cryptocj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

main() {    
    var keys: Array<UInt8> = "1234567812345678".toUtf8Array()
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalgfssffe".toUtf8Array()
    var ivec: Array<UInt8> = "0000000000000000".toUtf8Array()
    var encodeRes = aesEncode(inside, keys,ivec)
    println(toBase64String(encodeRes))
    if(toBase64String(encodeRes) != "PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw=") {
        return -1
    }
    ivec = "0000000000000000".toUtf8Array()
    var decodeRes = aesDecode(encodeRes, keys, ivec)
    println(String.fromUtf8(decodeRes))

    if(!String.fromUtf8(decodeRes).contains("skfhafahglkahglahglkahgalgfssffe")) {
        return -1
    }
    return 0
}

func aesEncode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)

    var keyRet = aesSetEncryptKey(keys, 128, key)

    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesCbcEncrypt(data[i], outside, Int32(data[i].size), key, ivec, AES_ENCRYPT)
        res.appendAll(outside)
    }   
    return res.toArray()
}

func aesDecode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)

    var keyRet = aesSetDecryptKey(keys, 128, key)

    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesCbcEncrypt(data[i], outside, Int32(data[i].size), key, ivec, AES_DECRYPT)
        res.appendAll(outside)
    }   
    return res.toArray()
}
