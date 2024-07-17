// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.rc2cj.*
import crypto4cj.utils.*
import encoding.base64.*
import encoding.hex.*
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
