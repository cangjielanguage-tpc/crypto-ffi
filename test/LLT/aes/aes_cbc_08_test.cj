// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.aescj.*
import crypto_ffi.utils.*
import stdx.encoding.base64.*
import std.collection.*
import std.unicode.*

main() { 
    // aesCbcEncrypt 加密数据为空    
    var keys: Array<UInt8> = "1234567812345678".toArray()
    var inside: Array<UInt8> = "rewrwsgsgsgdsdg".toArray()
    var ivec: Array<UInt8> = "0000000000000000432".toArray()
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), repeat: 0)
    aesSetEncryptKey(keys, 128, key)
    
    try {
        aesCbcEncrypt(inside, outside, key, ivec, AES_ENCRYPT)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

