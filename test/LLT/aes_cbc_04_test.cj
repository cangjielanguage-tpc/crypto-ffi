// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from std import collection.*
from cryptocj import aescj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*

main(){
    //未设置加密密钥
    var keys="1234567812345678"
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    var ivec="0000000000000000"  
    var res_en = cbcEnNokey(inside.toUtf8Array(),keys.toUtf8Array(),ivec.toUtf8Array() )  
    if(res_en != 0){
        return 1
    }
    return 0   
}

public func cbcEnNokey(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>):Int64{
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    try {
        aesCbcEncrypt(inside, outside,key, ivec, AES_ENCRYPT)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return 1
}
