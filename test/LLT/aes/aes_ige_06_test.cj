// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

main() { 
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalgfssffeskfhafahglkahglahglkahgalgfssffe".toUtf8Array()
    var ivec: Array<UInt8> = "00000000000000000000000000000000".toUtf8Array()
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(inside.size, item: 0)
    try {
        aesIgeEncrypt(inside, outside, key, ivec, AES_DECRYPT)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

