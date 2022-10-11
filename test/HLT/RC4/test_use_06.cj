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
    try{
        rc4(rc401_en, indata, outdata)  
    }catch(e:CryptoException){
        if(e.toString().contains("Please set the key first.")){
            return 0
        }  
        return 1
    }
    return 2
}