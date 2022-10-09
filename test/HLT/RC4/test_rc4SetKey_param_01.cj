// EXEC: cjc %import-path %L %l  %f
// EXEC: ./main

from cryptocj import rc4cj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*

main(){
    var rc401_en=RC4KEY()
    //设置秘钥，秘钥为空
    var data_key_origin=""
    var data_key=data_key_origin.toUtf8Array()
    try{
        rc4SetKey(rc401_en,data_key)
    }catch(e:CryptoException){
        if(e.toString().contains("Key length is greater than 0!")){
            return 0
        }
        return 1
    }
    return 2
}