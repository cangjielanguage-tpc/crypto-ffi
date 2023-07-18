// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

main() { 
    var keys: Array<UInt8> = "1234567812345678".toUtf8Array()
    var inside: Array<UInt8> = "gskfhafahglkahglahglkahsafafagafwefzsdfsdfggalgfssffeskfhafahglk".toUtf8Array()
    var ivec: Array<UInt8> = "0000000000000000000000000000000000000000000000000000000000000000".toUtf8Array()
    var encodeRes = aesEncode(inside, keys,ivec)
    println(toBase64String(encodeRes))
    if(toBase64String(encodeRes) != "WJZwkHvG4onIDInQAJ2bT2n37ccpSnKeo4MXiCJO41s6pznOD6EKMuCSH2M3/OR4GA9fyb0CLuw5PAMQPG0qDg==") {
        return -1
    }
    ivec = "0000000000000000000000000000000000000000000000000000000000000000".toUtf8Array()
    var decodeRes = aesDecode(encodeRes, keys, ivec)
    println(String.fromUtf8(decodeRes))

    if(!String.fromUtf8(decodeRes).contains("gskfhafahglkahglahglkahsafafagafwefzsdfsdfggalgfssffeskfhafahglk")) {
        return -1
    }
    return 0
}

func aesEncode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(inside.size, item: 0)
    aesSetEncryptKey(keys, 128, key)
    aesBiIgeEncrypt(inside, outside, key, ivec, AES_ENCRYPT)
    return outside
}

func aesDecode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(inside.size, item: 0)
    aesSetDecryptKey(keys, 128, key)
    aesBiIgeEncrypt(inside, outside, key, ivec, AES_DECRYPT)
    return outside
}
