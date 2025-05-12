// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.rc4cj.*
import stdx.encoding.base64.*
import std.collection.*
import std.math.*

main() {    
    var keys: Array<UInt8> = "1234567891111111".toArray()
    var indata: Array<UInt8> = "".toArray()
    var indataLen: Int32 = Int32(indata.size)
    var outdata: Array<UInt8> = Array<UInt8>(Int64(indataLen) , repeat: 0)
    var key = RC4KEY()
    rc4SetKey(key, keys)
    try {
        rc4(key, indata, outdata)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

