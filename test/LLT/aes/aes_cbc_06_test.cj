// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from std import collection.*
from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import hex.*
from encoding import base64.*

main(){
    //加密密钥数组为空
    var keys01=""
    var key = AESKEY()
    try {
        aesSetEncryptKey(keys01.toUtf8Array(), 128, key)
    }catch (e: Exception) {
        println(e.toString())
    }
    return 0   
}
