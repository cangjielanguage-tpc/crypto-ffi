// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.rc2cj.*
import crypto_ffi.utils.*
import stdx.encoding.base64.*
import stdx.encoding.hex.*
import std.collection.*
import std.math.*

main() {    
    var rc2key = RC2KEY()
    var keys: String = "1234567896465451"
    var datas: String = ""
    var iv: Array<UInt8> = "12134567".toArray()
    var res: Array<UInt8> = Array<UInt8>(8, repeat: 0)
    let num: Int32 = 0
    rc2SetKey(rc2key, keys.toArray(), 0)
    var inside: Array<UInt8> = datas.toArray()
    try {
        rc2Ofb64Encrypt(inside, res, rc2key, iv, num)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}
