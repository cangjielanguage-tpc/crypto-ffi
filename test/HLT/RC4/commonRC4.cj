import crypto_ffi.rc4cj.*
import crypto_ffi.utils.*
import stdx.encoding.hex.*
import stdx.encoding.base64.*
/*
function:设置RC4秘钥
   keyStr:秘钥字符串
   key：未设置秘钥的RC4KEY
*/
public func setRC4Key(key:RC4KEY,keyStr:String):Unit{
    var data_key=keyStr.toArray()
    rc4SetKey(key,data_key)
}

/*
function:RC4加密
   key:设置完成的秘钥
   originStr：要加密的字符串
   outLen：输出数组的长度
   expStr：预期加密后的字符串
*/
public func rc4Encrypt(key:RC4KEY,originStr:String,outLen:Int64,expStr:String):Int64{
    var indata: Array<UInt8> = originStr.toArray()
    var outdata: Array<UInt8> = Array<UInt8>(outLen , repeat: 0)
    rc4(key, indata, outdata)
    var res_en=toBase64String(outdata)
    if(res_en!=expStr){
         println("res_en="+res_en)
         return 1
    }
    return 0
}

/*
function:RC4解密
   key:设置完成的秘钥
   originStr：要加密的字符串
   outLen：输出数组的长度
   expStr：预期加密后的字符串
*/
public func rc4Decrypt(key:RC4KEY,originStr:String,outLen:Int64,expStr:String):Int64{
    var indata: Array<UInt8> = fromBase64String(originStr).getOrThrow()
    var outdata: Array<UInt8> = Array<UInt8>(outLen,repeat: 0)
    rc4(key, indata, outdata)
    var res_de=String.fromUtf8(outdata)
    if(res_de!=expStr){
        return 1
    }
    return 0
}