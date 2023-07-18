// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

main() { 
    // 未设置加密密钥   
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalgfssffe".toUtf8Array()
    var ivec: Array<UInt8> = "0000000000000000".toUtf8Array()
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)

    try {
        aesCbcEncrypt(inside, outside, key, ivec, AES_ENCRYPT)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    
    return -1
}


