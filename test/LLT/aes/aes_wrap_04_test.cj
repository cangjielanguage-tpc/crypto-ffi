// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

main() { 
    var keys: Array<UInt8> = "1234567812345678".toUtf8Array()  
    var inside: Array<UInt8> = "123dkahdsdfghjkldadadads7".toUtf8Array()
    var iv: Array<UInt8> = "12345678".toUtf8Array()
    var key = AESKEY()
    aesSetEncryptKey(keys, 128, key)
    var outside: Array<UInt8> = Array<UInt8>(inside.size + 8, item: 0)
    
    try {
        aesWrapEncrypt(key, iv, outside, inside)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

