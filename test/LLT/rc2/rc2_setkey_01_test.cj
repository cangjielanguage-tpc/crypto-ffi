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
    var keys: String = ""
    try {
        rc2SetKey(rc2key, keys.toArray(), 0)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}
