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
    var keys="1234567812345678"
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    var ivec="0000000000000000" 
    //要解密的数据未经过加密
    var res_de=cbcDe(inside.toUtf8Array(),keys.toUtf8Array(),ivec.toUtf8Array())
    var str_de=unsafe { String.fromUtf8Unchecked(res_de) }
    if(str_de==inside ){
        return 1
    }
    return 0
}