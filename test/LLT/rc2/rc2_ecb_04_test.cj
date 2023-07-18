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
    var res: Array<UInt8> = Array<UInt8>(9, item: 0)

    rc2SetKey(rc2key, keys.toUtf8Array(), 0)

    // 编码
    var inside: Array<UInt8> = datas.toUtf8Array()

    try {
        rc2EcbEncrypt(inside, res, rc2key, RC2_ENCRYPT)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}
