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
    //数据加解密ivec不一致
    var keys="1234567812345678"
    var keys_de="8888888888888888"
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    var ivec="0000000000000000"
    var ivec_de="9999999999999999"  
    var res_en= cbcEn(inside.toUtf8Array(),keys.toUtf8Array(),ivec.toUtf8Array() )  
    var str_en=toBase64String(res_en)
    var res_de=cbcDe(res_en,keys_de.toUtf8Array(),ivec_de.toUtf8Array())
    var str_de=unsafe { String.fromUtf8Unchecked(res_de) } 
    if(str_en!="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw=" || str_de==inside ){
        return 1
    }
    return 0   
}