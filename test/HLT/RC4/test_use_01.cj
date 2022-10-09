// EXEC: cjc %import-path %L %l  %f
// EXEC: ./main

from cryptocj import rc4cj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*
//设加密密钥-加密-设解密密钥与加密密钥一致-解密
main(){
    var rc401_en=RC4KEY()
    //设置秘钥
    var data_key_origin="34fsdfsdf"
    var data_key=data_key_origin.toUtf8Array()
    rc4SetKey(rc401_en,data_key)
    //加密
    var indata: Array<UInt8> = "helloword".toUtf8Array()
    var outdata: Array<UInt8> = Array<UInt8>(Int64(indata.size) , item: 0)
    rc4(rc401_en, indata, outdata)
    var res_en=toBase64String(outdata)
    if(res_en!="qXwAWfSG5wPo"){
         return 1
    }
    //解密
    var rc401_de=RC4KEY()
    //设置秘钥
    var data_key_origin_de="34fsdfsdf"
    var data_key_de=data_key_origin_de.toUtf8Array()
    rc4SetKey(rc401_de,data_key_de)
    var outdata02: Array<UInt8> = Array<UInt8>(Int64(outdata.size) , item: 0)
    rc4(rc401_de, outdata, outdata02)
    var res_de=String.fromUtf8(outdata02)
    if(res_de!="helloword"){
        return 2
    }
    return 0
}