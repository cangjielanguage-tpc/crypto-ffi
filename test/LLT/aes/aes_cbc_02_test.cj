// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.aescj.*
import crypto_ffi.utils.*
import stdx.encoding.base64.*
import std.collection.*
import std.unicode.*

main() { 
    // 未设置加密密钥   
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalgfssffe".toArray()
    var ivec: Array<UInt8> = "0000000000000000".toArray()
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), repeat: 0)

    try {
        aesCbcEncrypt(inside, outside, key, ivec, AES_ENCRYPT)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    
    return -1
}


