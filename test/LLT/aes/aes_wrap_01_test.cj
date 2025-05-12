// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.aescj.*
import crypto_ffi.utils.*
import stdx.encoding.base64.*
import std.collection.*
import std.unicode.*

main() { 
    var keys: Array<UInt8> = "1234567812345678".toArray()  
    var inside: Array<UInt8> = "123dkahdsdfghjkl".toArray()
    var iv: Array<UInt8> = "123dkahd".toArray()
    var key = AESKEY()
    aesSetEncryptKey(keys, 128, key)

    var outsideWrap: Array<UInt8> = Array<UInt8>(inside.size + 8, repeat: 0)
    aesWrapEncrypt(key, iv, outsideWrap, inside)
    println(toBase64String(outsideWrap))
    if(toBase64String(outsideWrap) != "bJJBE9S212fdrJB/2uZym+9N5+wREBR1") {
        return -1
    }
    
    aesSetDecryptKey(keys, 128, key)
    var outsideunWrap: Array<UInt8> = Array<UInt8>(outsideWrap.size - 8, repeat: 0)
    aesUnWrapEncrypt(key, iv, outsideunWrap, outsideWrap)
    println(String.fromUtf8(outsideunWrap))
    if(String.fromUtf8(outsideunWrap) != "123dkahdsdfghjkl" ) {
        return -1
    }
    return 0
}
