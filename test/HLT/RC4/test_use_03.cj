// EXEC: cjc %import-path %L %l  %f
// EXEC: ./main

from cryptocj import rc4cj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*
//重复设置解密密钥，最后一次生效
main(){
    var rc401_en=RC4KEY()
    //设置秘钥
    var data_key_origin01="34fsdfsdf"
    var data_key_origin02="fsfsf53453"
    var data_key01=data_key_origin01.toUtf8Array()
    var data_key02=data_key_origin02.toUtf8Array()
    rc4SetKey(rc401_en,data_key02)
    //加密
    var indata: Array<UInt8> = "helloword".toUtf8Array()
    var outdata: Array<UInt8> = Array<UInt8>(indata.size , item: 0)
    rc4(rc401_en, indata, outdata)
    var res_en=toBase64String(outdata)
    if(res_en!="vFrLwLbjJnLa"){
        return 1
    }
    //解密
    var rc401_de=RC4KEY()
    //设置秘钥
    var data_key_origin_de="fsfsf53453"
    var data_key_de=data_key_origin_de.toUtf8Array()
    rc4SetKey(rc401_de,data_key02)
    //最新一次设置的解密密钥与加密密钥不一致，解密错误
    rc4SetKey(rc401_de,data_key01)
    var outdata02: Array<UInt8> = Array<UInt8>(outdata.size , item: 0)
    rc4(rc401_de,  outdata, outdata02)
    var res_de=unsafe { String.fromUtf8Unchecked(outdata02) }
    if(res_de=="helloword"){
        return 2
    }
    return 0
}