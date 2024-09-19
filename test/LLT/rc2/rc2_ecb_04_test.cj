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
    var keys: String = "34fsdfsdf"

    var datas: String = "34fsdfsdfdsadasdasda3434"
    var res: Array<UInt8> = Array<UInt8>(9, repeat: 0)

    rc2SetKey(rc2key, keys.toArray(), 0)

    // 编码
    var inside: Array<UInt8> = datas.toArray()

    try {
        rc2EcbEncrypt(inside, res, rc2key, RC2_ENCRYPT)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}
