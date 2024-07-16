// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.collection.*
import crypto4cj.aescj.*
import crypto4cj.utils.*
import encoding.hex.*
import encoding.base64.*

main(){
    //加密密钥数组为空
    var keys01=""
    var key = AESKEY()
    try {
        aesSetEncryptKey(keys01.toArray(), 128, key)
    }catch (e: Exception) {
        println(e.toString())
    }
    return 0   
}
