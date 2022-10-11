// EXEC: cjc %import-path %L %l  %f
// EXEC: ./main

from cryptocj import rc4cj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*
//加解密未设置密钥
main(){
    var rc401_en=RC4KEY()
    //加密
    var indata: Array<UInt8> = "helloword".toUtf8Array()
    var outdata: Array<UInt8> = Array<UInt8>(Int64(indata.size) , item: 0)
    rc4(rc401_en, indata, outdata)
    var res_en=toBase64String(outdata)
    if(res_en!="aGVsbG93b3Jk"){
        return 1
    }
    var rc401_de=RC4KEY()
    var outdata02: Array<UInt8> = Array<UInt8>(Int64(indata.size) , item: 0)
    rc4(rc401_de,outdata, outdata02)
    var res_de=String.fromUtf8(outdata02)
    if(res_de!="helloword"){
        return 2
    }
    return 0
}