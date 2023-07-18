// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import hex.*
from std import collection.*
from std import unicode.*

main() {    
    var keys: Array<UInt8> = "1234567812345678".toUtf8Array()
    var inside: Array<UInt8> = "".toUtf8Array()
    var encodeRes = aesEncode(inside, keys)
    if(encodeRes != 0) {
        return -1
    }
    return 0
}

func aesEncode(inside: Array<UInt8>, keys: Array<UInt8>): Int64 {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    aesSetEncryptKey(keys, 128, key)
    try {
        aesEcbEncrypt(inside, outside, key, AES_ENCRYPT)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    
    return -1
}


