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
    //ivec.size=17(非16)
    var keys="1234567812345678"
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    var ivec="0000000000000000" 
    var res_en= cbcEn(inside.toUtf8Array(),keys.toUtf8Array(),ivec.toUtf8Array() )  
    var str_en=toBase64String(res_en)
    var res_de=cbcDe(res_en,keys.toUtf8Array(),ivec.toUtf8Array())
    var str_de=String.fromUtf8(res_de)
    println(str_en)
    if(str_en!="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw=" || str_de!=inside ){
        return 1
    }
    return 0   
}