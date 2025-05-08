// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.aescj.*
import crypto_ffi.utils.*
import stdx.encoding.base64.*
import std.collection.*
import std.unicode.*

main() { 
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalgfssffeskfhafahglkahglahglkahgalgfssffe".toArray()
    var ivec: Array<UInt8> = "0000000000000000000000000000000000000000000000000000000000000000".toArray()
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(inside.size, repeat: 0)
    try {
        aesBiIgeEncrypt(inside, outside, key, ivec, AES_DECRYPT)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

