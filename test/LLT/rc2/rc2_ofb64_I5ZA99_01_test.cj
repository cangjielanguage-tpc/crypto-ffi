// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import rc2cj.*
from crypto4cj import utils.*
from encoding import base64.*
from encoding import hex.*
from std import collection.*
from std import math.*

main() {    
    var rc2key = RC2KEY()
    var keys: String = "34fsdfsdf"
    var datas: String = "34fsdfsdfdsadasdasda3434"
    //datas = [51, 52, 102, 115, 100, 102, 115, 100, 102, 100, 115, 97, 100, 97, 115, 100, 97, 115, 100, 97, 51, 52, 51, 52]

    var iv: Array<UInt8> = [56, 56, 56, 56, 56, 56, 56, 56]
    var res: Array<UInt8> = Array<UInt8>(8, item: 0)
    let num: Int32 = 0

    rc2SetKey(rc2key, keys.toUtf8Array(), 1024)

    // 编码
    var inside: Array<UInt8> = datas.toUtf8Array()
    var insides2: ArrayList<Array<UInt8>> = arrayTo2Array(inside, 8)
    var a: ArrayList<UInt8> = ArrayList<UInt8>()

    for(i in 0..insides2.size) { 
        rc2Ofb64Encrypt(insides2[i], res, rc2key, iv, num)
        var b = res
        a.appendAll(b)
    }
    var resultE = toHexString(a.toArray())
    //println(a.toArray())

    if(a.toArray() != [161, 220, 72, 4, 173, 31, 48, 81, 143, 119, 101, 238, 27, 43, 15, 165, 228, 32, 240, 213, 190, 88, 176, 54]) {
        return -1
    }

    // 解码
    var rc2de = RC2KEY()
    var keys2: String = "34fsdf34343sdf"
    rc2SetKey(rc2de, keys2.toUtf8Array(), 1024)
    var deRes: Array<UInt8> = Array<UInt8>(8, item: 0)
    var deData = fromHexString(resultE).getOrThrow()
    var insides3: ArrayList<Array<UInt8>> = arrayTo2Array(deData, 8)
    var c: ArrayList<UInt8> = ArrayList<UInt8>() 
    iv = [56, 56, 56, 56, 56, 56, 56, 56]
    for(i in 0..insides3.size) { 
        rc2Ofb64Encrypt(insides3[i], deRes, rc2de, iv, num)
        var b = deRes
        c.appendAll(b)
    }
    //println(c.toArray())
    if(c.toArray() != [213, 29, 156, 166, 43, 153, 161, 6, 88, 220, 192, 179, 2, 166, 53, 99, 44, 107, 27, 136, 38, 244, 199, 239]) {
        return -1
    }
    return 0
}
