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
    //未设置加密密钥
    var keys="1234567812345678"
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    try{
        var res_en= ecbEnNokey(inside.toUtf8Array(),keys.toUtf8Array())
    }catch(e:CryptoException){
        if(e.toString().contains("Please set the encrypto key first.")){
            return 0
        }
        return 1
    }
    return 2   
}
