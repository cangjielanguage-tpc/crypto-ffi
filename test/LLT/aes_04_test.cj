// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import aescj.*
from cryptocj import utils.*
from encoding import hex.*
from std import collection.*
from std import unicode.*

main() {    
    var keys: Array<UInt8> = "1234567812345678".toUtf8Array()
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalg".toUtf8Array()
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(9, item: 0)
    var keyRet = aesSetEncryptKey(keys, 128, key)
    try{
        aesEncrypt(inside, outside, key)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return 1
}
