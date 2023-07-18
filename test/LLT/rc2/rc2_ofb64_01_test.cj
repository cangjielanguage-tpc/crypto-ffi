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
    var keys: String = "1234567896465451"
    var datas: String = "helloword"
    println(datas.toUtf8Array())
    var iv: Array<UInt8> = "12134567".toUtf8Array()
    var res: Array<UInt8> = Array<UInt8>(8, item: 0)
    let num: Int32 = 0

    rc2SetKey(rc2key, keys.toUtf8Array(), 0)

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
    println("encrypt: ${resultE}")
    if(resultE != "2f93223a116ab06bd418558128684e1d") {
        return -1
    }


    // 解码
    var deRes: Array<UInt8> = Array<UInt8>(8, item: 0)
    var deData = fromHexString(resultE).getOrThrow()
    var insides3: ArrayList<Array<UInt8>> = arrayTo2Array(deData, 8)
    var c: ArrayList<UInt8> = ArrayList<UInt8>() 
    iv = "12134567".toUtf8Array()
    for(i in 0..insides3.size) { 
        rc2Ofb64Encrypt(insides3[i], deRes, rc2key, iv, num)
        var b = deRes
        c.appendAll(b)
    }
    //println(c.toArray())
    var decryptRes = String.fromUtf8(c.toArray())
    println("decrypt:${decryptRes}")
    if(!decryptRes.contains(datas)) {
        return -1
    }
    return 0
}
