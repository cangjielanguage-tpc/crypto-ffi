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
    //重复设置解密密码，最后一次生效
    var keys="1234567812345678"
    var keys02="1111111111111111"
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    var ivec="0000000000000000" 
    var res_en= cbcEn(inside.toUtf8Array(),keys.toUtf8Array(),ivec.toUtf8Array() )  
    var str_en=toBase64String(res_en)
    if(str_en!="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="){
        return 1
    }   
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    aesSetDecryptKey(keys.toUtf8Array(), 128, key)
    aesSetDecryptKey(keys02.toUtf8Array(), 128, key)
     

    var data: ArrayList<Array<UInt8>> = arrayTo2Array(res_en, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesCbcEncrypt(data[i], outside, key, ivec.toUtf8Array(), AES_DECRYPT)
        res.appendAll(outside)
    }   
    var res_de=res.toArray()    
    var str_de= unsafe { String.fromUtf8Unchecked(res_de) }
    if(str_de==inside ){
        return 2
    }
    return 0   
}