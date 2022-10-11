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
    //8<ivec.size<=16
    var keys="1234567812345678"
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    var ivec="222222222" 
    var res_en= cbcEn(inside.toUtf8Array(),keys.toUtf8Array(),ivec.toUtf8Array() )  
    var str_en=toBase64String(res_en)
    var res_de=cbcDe(res_en,keys.toUtf8Array(),ivec.toUtf8Array())
    var str_de=String.fromUtf8(res_de)
    if(str_en!="WPbfi8FrnSFFwhge6XYVZst9PQrTbj12039jCKqM508=" || str_de!=inside ){
        return 1
    }
    return 0   
}