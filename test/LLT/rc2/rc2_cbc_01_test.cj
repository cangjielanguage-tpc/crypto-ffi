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
    var res: Array<UInt8> = Array<UInt8>(8, repeat: 0)

    rc2SetKey(rc2key, keys.toArray(), 0)

    // 编码
    var inside: Array<UInt8> = datas.toArray()
    var insides2: ArrayList<Array<UInt8>> = arrayTo2Array(inside, 8)
    println(insides2)
    var a: ArrayList<UInt8> = ArrayList<UInt8>()
   
    for(i in 0..insides2.size) { 
        rc2CbcEncrypt(insides2[i], res, rc2key, iv, RC2_ENCRYPT)
        var b = res
        a.add(all: b)
    }
    var resultE = toHexString(a.toArray())
    println("encrypt: ${resultE}")
    if(resultE != "173e2d3a6ede8c18262920ec196a6cbd") {
        return -1
    }

    // 解码
    var deRes: Array<UInt8> = Array<UInt8>(8, repeat: 0)
    var deData = fromHexString(resultE).getOrThrow()
    var insides3: ArrayList<Array<UInt8>> = arrayTo2Array(deData, 8)
    var c: ArrayList<UInt8> = ArrayList<UInt8>() 
    iv = "53456637".toArray()
    for(i in 0..insides3.size) { 
        rc2CbcEncrypt(insides3[i], deRes, rc2key, iv, RC2_DECRYPT)
        var b = deRes
        c.add(all: b)
    }
    println(c.toArray())
    var decryptRes = String.fromUtf8(c.toArray())
    println("decrypt:${decryptRes}")
    if(!decryptRes.contains(datas)) {
        return -1
    }
    return 0
}
