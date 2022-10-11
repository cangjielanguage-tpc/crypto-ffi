// EXEC: cjc %import-path %L %l  %f
// EXEC: ./main

from cryptocj import rc4cj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*

main(){
    var rc401_en=RC4KEY()
    //设置秘钥
    var data_key_origin="34fsdfsdf"
    var data_key=data_key_origin.toUtf8Array()
    rc4SetKey(rc401_en,data_key)
    //加密,data.size==0
    var indata: Array<UInt8> = "".toUtf8Array()
    var outdata: Array<UInt8> = Array<UInt8>(indata.size , item: 0)
    try{
        rc4(rc401_en, indata, outdata) 
    }catch(e:CryptoException){
        if(e.toString().contains("The indata or outdata cannot be empty.")){
            return 0
        }  
        return 1
    }
    return 2
}