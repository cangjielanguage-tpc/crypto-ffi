import std.collection.*
import crypto4cj.rc2cj.*
import crypto4cj.utils.*
import encoding.hex.*
import encoding.base64.*
/*
******************public func rc2SetKey(key: RC2KEY, data: Array<UInt8>, bits: Int32): Unit*******************
function:设置RC2秘钥
   keyStr:秘钥字符串
   key：未设置秘钥的RC4KEY
*/
public func setRC2Key(key:RC2KEY,keyStr:String,bits:Int32):Unit{
    var data_key=keyStr.toArray()
    rc2SetKey(key,data_key,bits)
}
/*
*******public func rc2Ofb64Encrypt(inside: Array<UInt8>, out: Array<UInt8>, schedule: RC2KEY, ivec: Array<UInt8>): Unit*****
function:验证加解密结果是否与预期字符串相等
    key：已设置秘钥的RC4KEY
    originStr：要加密/解密的字符串
    out：输出缓冲区,默认大小为8
    bit:生成二维数组关联数组和位数
    iv:偏移量
    expStr：预期加密/解密得到的字符串
*/
public func ofb64Encrypt(key:RC2KEY,originStr:String,expStr:String,out!: Array<UInt8>=Array<UInt8>(8,item:0),bit!:Int64=8,iv!:String="88888888",num!:Int32=RC2_BLOCK-1):Int64{
    var inside=arrayTo2Array(originStr.toArray(), bit)
    var ievc=iv.toArray()
    var target=ArrayList<UInt8>()
    for (i in inside){
        rc2Ofb64Encrypt(i,out,key,ievc,num)
        target.appendAll(out)
    }
    var tempEn=toHexString(Array<UInt8>(target))
    if(expStr!=tempEn){
        println(tempEn)
        return 1
    }
    return 0
}
public func ofb64Decrypt(key:RC2KEY,originStr:String,expStr:String,out!: Array<UInt8>=Array<UInt8>(8,item:0),bit!:Int64=8,iv!:String="88888888",num!:Int32=RC2_BLOCK-1):Int64{
    var inside=arrayTo2Array(fromHexString(originStr).getOrThrow(), bit)
    var ievc=iv.toArray()
    var target=ArrayList<UInt8>()
    for (i in inside){
        rc2Ofb64Encrypt(i,out,key,ievc,num)
        target.appendAll(out)
    }
    var tempDe=String.fromUtf8(Array<UInt8>(target))
    if(expStr!=tempDe){
        println(tempDe)
        return 1
    }
    return 0
}

/*
*******public func rc2EcbEncrypt(inside: Array<UInt8>, out: Array<UInt8>, key: RC2KEY, enc: Int32): Unit*****
function:验证加解密结果是否与预期字符串相等
    key：已设置秘钥的RC4KEY
    originStr：要加密/解密的字符串
    out：输出缓冲区,默认大小为8
    bit:生成二维数组关联数组和位数
    iv:偏移量
    expStr：预期加密/解密得到的字符串
*/
public func ecbEncrypt(key:RC2KEY,originStr:String,expStr:String,out!: Array<UInt8>=Array<UInt8>(8,item:0),bit!:Int64=8):Int64{
    var inside=arrayTo2Array(originStr.toArray(), 8)
    var target=ArrayList<UInt8>()
    for (i in inside){
        rc2EcbEncrypt(i,out,key,RC2_ENCRYPT)
        target.appendAll(out)
    }
    var tempEn=toHexString(Array<UInt8>(target))
    if(expStr!=tempEn){
        return 1
    }
    return 0
}
public func ecbDecrypt(key:RC2KEY,originStr:String,expStr:String,out!: Array<UInt8>=Array<UInt8>(8,item:0),bit!:Int64=8):Int64{
    var inside=arrayTo2Array(fromHexString(originStr).getOrThrow(), bit)
    var target=ArrayList<UInt8>()
    for (i in inside){
        rc2EcbEncrypt(i,out,key,RC2_DECRYPT)
        target.appendAll(out)
    }
    var tempDe=String.fromUtf8(Array<UInt8>(target))
    if(expStr!=tempDe){
        return 1
    }
    return 0
}
/*
*******public func rc2CbcEncrypt(inside: Array<UInt8>, out: Array<UInt8>, ks: RC2KEY, iv: Array<UInt8>, enc: Int32): Unit*****
function:验证加解密结果是否与预期字符串相等
    key：已设置秘钥的RC4KEY
    originStr：要加密/解密的字符串
    out：输出缓冲区,默认大小为8
    bit:生成二维数组关联数组和位数
    iv:偏移量
    expStr：预期加密/解密得到的字符串
*/
public func cbcEncrypt(key:RC2KEY,originStr:String,expStr:String,out!: Array<UInt8>=Array<UInt8>(8,item:0),bit!:Int64=8,iv!:String="88888888"):Int64{
    var inside=arrayTo2Array(originStr.toArray(), bit)
    var ievc=iv.toArray()
    var target=ArrayList<UInt8>()
    for (i in inside){
        rc2CbcEncrypt(i,out,key,ievc,RC2_ENCRYPT)
        target.appendAll(out)
    }
    var tempEn=toHexString(Array<UInt8>(target))
    if(expStr!=tempEn){
        println(tempEn)
        return 1
    }
    return 0
}
public func cbcDecrypt(key:RC2KEY,originStr:String,expStr:String,out!: Array<UInt8>=Array<UInt8>(8,item:0),bit!:Int64=8,iv!:String="88888888"):Int64{
    var inside=arrayTo2Array(fromHexString(originStr).getOrThrow(), bit)
    var ievc=iv.toArray()
    var target=ArrayList<UInt8>()
    for (i in inside){
        rc2CbcEncrypt(i,out,key,ievc,RC2_DECRYPT)
        target.appendAll(out)
    }
    var tempDe=String.fromUtf8(Array<UInt8>(target))
    if(expStr!=tempDe){
        println(tempDe)
        return 1
    }
    return 0
}

/*
*******public func rc2Cfb64Encrypt(inside: Array<UInt8>, out: Array<UInt8>, schedule: RC2KEY, ivec: Array<UInt8>, num: Int32, enc: Int32)*****
function:验证加解密结果是否与预期字符串相等
    key：已设置秘钥的RC4KEY
    originStr：要加密/解密的字符串
    out：输出缓冲区,默认大小为8
    bit:生成二维数组关联数组和位数
    iv:偏移量
    num:偏移量长度
    expStr：预期加密/解密得到的字符串
*/
public func cfb64Encrypt(key:RC2KEY,originStr:String,expStr:String,out!: Array<UInt8>=Array<UInt8>(8,item:0),bit!:Int64=8,iv!:String="88888888",num!:Int32=Int32(iv.size)-1):Int64{
    var inside=arrayTo2Array(originStr.toArray(), bit)
    var ievc=iv.toArray()
    var target=ArrayList<UInt8>()
    for (i in inside){
        rc2Cfb64Encrypt(i,out,key,ievc,num,RC2_ENCRYPT)
        target.appendAll(out)
    }
    var tempEn=toHexString(Array<UInt8>(target))
    if(expStr!=tempEn){
        println(tempEn)
        return 1
    }
    return 0
}
public func cfb64Decrypt(key:RC2KEY,originStr:String,expStr:String,out!: Array<UInt8>=Array<UInt8>(8,item:0),bit!:Int64=8,iv!:String="88888888",num!:Int32=Int32(iv.size)-1):Int64{
    var inside=arrayTo2Array(fromHexString(originStr).getOrThrow(), bit)
    var ievc=iv.toArray()
    var target=ArrayList<UInt8>()
    for (i in inside){
        rc2Cfb64Encrypt(i,out,key,ievc,num,RC2_DECRYPT)
        target.appendAll(out)
    }
    var tempDe=String.fromUtf8(Array<UInt8>(target))
    if(expStr!=tempDe){
        println(tempDe)
        return 1
    }
    return 0
}