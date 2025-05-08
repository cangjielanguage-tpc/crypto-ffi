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
    //未设置加密密钥
    var keys="1234567812345678"
    var inside ="skfhafahglkahglahglkahgalgfssffe"
    try{
        ecbEnNokey(inside.toArray(),keys.toArray())
    }catch(e:CryptoException){
        if(e.toString().contains("Please set the encrypto key first.")){
            return 0
        }
        return 1
    }
    return 2   
}
