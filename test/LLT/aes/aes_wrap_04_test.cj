// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.aescj.*
import crypto_ffi.utils.*
import stdx.encoding.base64.*
import std.collection.*
import std.unicode.*

main() { 
    var keys: Array<UInt8> = "1234567812345678".toArray()  
    var inside: Array<UInt8> = "123dkahdsdfghjkldadadads7".toArray()
    var iv: Array<UInt8> = "12345678".toArray()
    var key = AESKEY()
    aesSetEncryptKey(keys, 128, key)
    var outside: Array<UInt8> = Array<UInt8>(inside.size + 8, repeat: 0)
    
    try {
        aesWrapEncrypt(key, iv, outside, inside)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

