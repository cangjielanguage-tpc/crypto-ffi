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
    let num: Int32 = 8

    rc2SetKey(rc2key, keys.toUtf8Array(), 1024)

    // 编码
    var inside: Array<UInt8> = datas.toUtf8Array()
    try {
        rc2Ofb64Encrypt(inside, res, rc2key, iv, num)    
    }catch(e: CryptoException) {
        if(!e.toString().contains("0 <= num < 8.")) {
            return -1
        }
        return 0
    }
    
    return -1
}
