// DEPENDENCE: commonfunc.cj
// EXEC: cjc %import-path %L %l commonfunc.cj %f
// EXEC: ./main
import std.unittest.*
import std.collection.*
import std.unittest.testmacro.*
import crypto_ffi.aescj.*
import crypto_ffi.utils.*
import stdx.encoding.hex.*
import stdx.encoding.base64.*

main(){
    //未设置解密密钥
    var keys="1234567812345678"
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    var res_en= ecbEn(inside.toArray(),keys.toArray())
    try{
        ecbDeNoKey(res_en,keys.toArray())
    }catch(e:CryptoException){
        if(e.toString().contains("Please set the decrypto key first.")){
            return 0
        }
        return 1
    }
    return 2 
}

