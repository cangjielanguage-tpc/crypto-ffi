// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from std import collection.*
from cryptocj import aescj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*

main(){
    //加密密钥数组为空
    var keys="1234567812345678"
    var keys01=""
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    var ivec="0000000000000000" 
    var res_en= cbcEn(inside.toUtf8Array(),keys01.toUtf8Array(),ivec.toUtf8Array() )  
    return 0   
}
public func cbcEn(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>):Array<UInt8>{
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)

    try {
        aesSetEncryptKey(keys, 128, key)
    }catch (e: Exception) {
        println(e.toString())
    }

    return outside
}