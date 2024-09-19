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
    var datas: String = "helloword"
    var iv: Array<UInt8> = "53456637".toArray()
    var res: Array<UInt8> = Array<UInt8>(8, repeat: 0)
    let num: Int32 = 0

    // 编码
    var inside: Array<UInt8> = datas.toArray()
    try {
        rc2Ofb64Encrypt(inside, res, rc2key, iv, num)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}
