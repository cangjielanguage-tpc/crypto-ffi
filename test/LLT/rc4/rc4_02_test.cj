// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.unittest.*
import std.collection.*
import std.unittest.testmacro.*
import crypto4cj.rc4cj.*
import crypto4cj.utils.*
import encoding.hex.*
import encoding.base64.*
//data.size==0
main(){
    var rc401_en=RC4KEY()
    //设置秘钥
    var data_key_origin=""
    var data_key=data_key_origin.toArray()
    try {
        rc4SetKey(rc401_en,data_key)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}