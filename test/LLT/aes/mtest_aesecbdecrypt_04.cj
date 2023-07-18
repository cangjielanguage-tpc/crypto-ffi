// DEPENDENCE: commonfunc.cj
// EXEC: cjc %import-path %L %l commonfunc.cj %f
// EXEC: ./main
from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import hex.*
from encoding import base64.*

main(){
    //未设置解密密钥
    var keys="1234567812345678"
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    var res_en= ecbEn(inside.toUtf8Array(),keys.toUtf8Array())
    try{
        ecbDeNoKey(res_en,keys.toUtf8Array())
    }catch(e:CryptoException){
        if(e.toString().contains("Please set the decrypto key first.")){
            return 0
        }
        return 1
    }
    return 2 
}

