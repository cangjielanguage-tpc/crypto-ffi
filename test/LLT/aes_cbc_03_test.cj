// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from std import collection.*
from cryptocj import aescj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*

main(){
    //未设置解密密钥
    var keys="1234567812345678"
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    var ivec="0000000000000000" 
    var res_en= cbcEn(inside.toUtf8Array(),keys.toUtf8Array(),ivec.toUtf8Array() )  
    var str_en=toBase64String(res_en)
    var res_de=cbcDeNoKey(res_en,keys.toUtf8Array(),ivec.toUtf8Array())
    if(res_de != 0){
        return 1
    }
    return 0   
}
public func cbcEn(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>):Array<UInt8>{
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)

    var keyRet = aesSetEncryptKey(keys, 128, key)

    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesCbcEncrypt(data[i], outside, key, ivec, AES_ENCRYPT)
        res.appendAll(outside)
    }   
    return res.toArray()
}

public func cbcDeNoKey(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>):Int64{
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    try {
        aesCbcEncrypt(inside, outside, key, ivec, AES_DECRYPT)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return 1
}