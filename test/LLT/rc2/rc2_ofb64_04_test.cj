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
    var iv: Array<UInt8> = "12134567".toUtf8Array()
    var res: Array<UInt8> = Array<UInt8>(9, item: 0)
    let num: Int32 = 0

    rc2SetKey(rc2key, keys.toUtf8Array(), 0)

    // 编码
    var inside: Array<UInt8> = datas.toUtf8Array()
    try {
        rc2Ofb64Encrypt(inside, res, rc2key, iv, num)
    }catch(e: Exception) {
        if(!e.toString().contains("The out length should be 8 byte.")) {
            return -1
        }
        return 0
    }
    return -2
}
