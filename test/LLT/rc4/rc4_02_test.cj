// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
from crypto4cj import rc4cj.*
from crypto4cj import utils.*
from encoding import hex.*
from encoding import base64.*
//data.size==0
main(){
    var rc401_en=RC4KEY()
    //设置秘钥
    var data_key_origin=""
    var data_key=data_key_origin.toUtf8Array()
    try {
        rc4SetKey(rc401_en,data_key)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}