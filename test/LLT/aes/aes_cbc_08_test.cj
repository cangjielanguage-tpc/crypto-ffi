// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

main() { 
    // aesCbcEncrypt 加密数据为空    
    var keys: Array<UInt8> = "1234567812345678".toUtf8Array()
    var inside: Array<UInt8> = "rewrwsgsgsgdsdg".toUtf8Array()
    var ivec: Array<UInt8> = "0000000000000000432".toUtf8Array()
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    aesSetEncryptKey(keys, 128, key)
    
    try {
        aesCbcEncrypt(inside, outside, key, ivec, AES_ENCRYPT)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

