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
    var datas: String = "helloword"
    var iv: Array<UInt8> = "53456637".toArray()
    var res: Array<UInt8> = Array<UInt8>(9, repeat: 0)

    rc2SetKey(rc2key, keys.toArray(), 0)

    // 编码
    var inside: Array<UInt8> = datas.toArray()
    try {
        rc2CbcEncrypt(inside, res, rc2key, iv, RC2_ENCRYPT)
    }catch(e: Exception) {
        println(e.toString())
        if(!e.toString().contains("The out length should be 8 byte.")) {
            return -1
        }
        return 0
    }
    return -2
}
