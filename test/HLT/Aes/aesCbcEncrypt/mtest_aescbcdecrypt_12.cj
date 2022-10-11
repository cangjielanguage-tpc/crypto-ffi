// DEPENDENCE: commonfunc.cj
// EXEC: cjc %import-path %L %l commonfunc.cj %f
// EXEC: ./main
from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
from cryptocj import aescj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*

main(){
    //重复设置加密密码，最后一次生效
    var key01="111111111111111".toUtf8Array()
    var key02="1234567812345678".toUtf8Array()
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    var ivec="0000000000000000"
    var iv_en=ivec.toUtf8Array()
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    aesSetEncryptKey(key01, 128, key)
    aesSetEncryptKey(key02, 128, key)
    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside.toUtf8Array(), Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesCbcEncrypt(data[i], outside, key, iv_en, AES_ENCRYPT)
        res.appendAll(outside)
    }   
    var res_en=res.toArray()    

    var str_en=toBase64String(res_en)
    if(str_en!="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="){
        return 1
    }
    var res_de=cbcDe(res_en,key02,ivec.toUtf8Array())
    var str_de=String.fromUtf8(res_de)
    if(str_de!=inside ){
        return 2
    }
    return 0   
}