// DEPENDENCE: rsa_05_test_pri.pem
// DEPENDENCE: rsa_05_test_pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from cryptocj import utils.*
from std import os.posix.*
from std import fs.*
from std import collection.*

/*
@brief : 私钥加密
@para  : clear_text  -[i] 需要进行加密的明文
         pri_key     -[i] 私钥路径
         padtype     -[i] 填充方式
@return: 加密后的数据
**/
func rsaPriEncrypt(clear_text: Array<UInt8>, pri_key:String, padtype: PADDING): Array<UInt8> {
    var encrypt_text = ArrayList<UInt8>()
    let rsa: RSA = pemReadRsaPri(pri_key, false)

    // 获取RSA单次可以处理的数据的最大长度
    let len: Int32 = rsaSize(rsa)
    let block_len = padtype.getFlen(len)    // 因为填充方式为RSA_PKCS1_PADDING, 所以要在len基础上减去11
    // 申请内存：存贮加密后的密文数据
    var sub_text: Array<UInt8> = Array<UInt8>(Int64(len), item: 0)
    var pos: Int64 = 0
    var ret: Int64 = 0
    var sub_str = Array<UInt8>()
    // 对数据进行分段加密（返回值是加密后数据的长度）
    while (pos < clear_text.size) {
        if (pos + Int64(block_len) > clear_text.size) {
            sub_str = clear_text.slice(pos, clear_text.size - pos)
        } else {
            sub_str = clear_text.slice(pos, Int64(block_len))
        }
        sub_text = Array<UInt8>(Int64(len), item: 0)
        let ret = rsaPrivateEncrypt(block_len/* Int32(sub_str.size) */, sub_str, sub_text, rsa, padtype)
        if (ret >= 0) {
            encrypt_text.appendAll(sub_text/* .slice(0, Int64(ret)) */)
        }
        pos += Int64(block_len)
    }
 
    // 释放内存  
    rsaFree(rsa)
    return encrypt_text.toArray()
}

/*
@brief : 公钥解密
@para  : cipher_text -[i] 加密的密文
         pub_key     -[i] 公钥路径
         padtype     -[i] 填充方式
@return: 解密后的数据
**/
func rsaPubDecrypt(cipher_text: Array<UInt8>, pub_key: String, padtype: PADDING): Array<UInt8> {
    var decrypt_text = ArrayList<UInt8>()
    // 注意-------使用第1种格式的公钥进行解密
    let rsa: RSA = pemReadRsaPub(pub_key, false, 1) 

    // 获取RSA单次处理的最大长度
    let len: Int32 = rsaSize(rsa)
    var sub_text: Array<UInt8> = Array<UInt8>(Int64(len), item: 0)
    var pos: Int64 = 0
    var ret: Int32 = 0
    var sub_str = Array<UInt8>()
    // 对密文进行分段解密
    while (pos < cipher_text.size) {
        sub_str = cipher_text.slice(pos, Int64(len))
        sub_text = Array<UInt8>(Int64(len), item: 0)
        ret = rsaPublicDecrypt(len, sub_str, sub_text, rsa, padtype)
        if (ret >= 0) {
            decrypt_text.appendAll(sub_text.slice(0, Int64(ret)))
        }
        pos += Int64(len)
    }
 
    // 释放内存  
    rsaFree(rsa)
    return decrypt_text.toArray()
}

/*
@brief : 公钥加密
@para  : clear_text  -[i] 需要进行加密的明文
         pub_key     -[i] 公钥路径
         padtype     -[i] 填充方式
@return: 加密后的数据
**/
func rsaPubEncrypt(clear_text: Array<UInt8>, pub_key: String, padtype: PADDING): Array<UInt8> {
    var encrypt_text = ArrayList<UInt8>()
    let rsa: RSA = pemReadRsaPub(pub_key, false, 1)

    // 获取RSA单次可以处理的数据的最大长度
    let len: Int32 = rsaSize(rsa)
    let block_len = padtype.getFlen(len)    // 单次加密数据的最大长度
    // 申请内存：存贮加密后的密文数据
    var sub_text: Array<UInt8> = Array<UInt8>(Int64(len), item: 0)
    var pos: Int64 = 0
    var ret: Int64 = 0
    var sub_str = Array<UInt8>()
    // 对数据进行分段加密（返回值是加密后数据的长度）
    while (pos < clear_text.size) {
        if (pos + Int64(block_len) > clear_text.size) {
            sub_str = clear_text.slice(pos, clear_text.size - pos)
        } else {
            sub_str = clear_text.slice(pos, Int64(block_len))
        }     
        sub_text = Array<UInt8>(Int64(len), item: 0)
        let ret = rsaPublicEncrypt(block_len, sub_str, sub_text, rsa, padtype)
        if (ret >= 0) {
            encrypt_text.appendAll(sub_text)
        }
        pos += Int64(block_len)
    }
 
    // 释放内存  
    rsaFree(rsa)
    return encrypt_text.toArray()
}

/*
@brief : 私钥解密
@para  : cipher_text -[i] 加密的密文
         pri_key     -[i] 私钥路径
         padtype     -[i] 填充方式
@return: 解密后的数据
**/
func rsaPriDecrypt(cipher_text: Array<UInt8>, pri_key: String, padtype: PADDING): Array<UInt8> {
    var decrypt_text = ArrayList<UInt8>()
    // 注意-------使用第1种格式的公钥进行解密
    let rsa: RSA = pemReadRsaPri(pri_key, false) 

    // 获取RSA单次处理的最大长度
    let len: Int32 = rsaSize(rsa)
    var sub_text: Array<UInt8> = Array<UInt8>(Int64(len), item: 0)
    var pos: Int64 = 0
    var ret: Int32 = 0
    var sub_str = Array<UInt8>()
    // 对密文进行分段解密
    while (pos < cipher_text.size) {
        sub_str = cipher_text.slice(pos, Int64(len))
        sub_text = Array<UInt8>(Int64(len), item: 0)
        ret = rsaPrivateDecrypt(len, sub_str, sub_text, rsa, padtype)
        if (ret >= 0) {
            decrypt_text.appendAll(sub_text.slice(0, Int64(ret)))
        }
        pos += Int64(len)
    }
 
    // 释放内存  
    rsaFree(rsa)
    return decrypt_text.toArray()
}

main() {  
    try {
        // 原始明文  
        let src_text: String = "test begin\n this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! \ntest end"
        var path: String = getcwd()
        let pri_key: String = "${path}/rsa_05_test_pri.pem"
        let pub_key: String = "${path}/rsa_05_test_pub.pem"
        var padtype = RSA_PKCS1_PADDING
        let srcArray = src_text.toUtf8Array()
        var encrypt_text = rsaPriEncrypt(srcArray, pri_key, padtype)
        var decrypt_text = rsaPubDecrypt(encrypt_text, pub_key, padtype).slice(0, srcArray.size)
        if (src_text != unsafe{String.fromUtf8Unchecked(decrypt_text)}) {
            return -1
        }

        encrypt_text = rsaPubEncrypt(srcArray, pub_key, padtype)
        decrypt_text = rsaPriDecrypt(encrypt_text, pri_key, padtype).slice(0, srcArray.size)
        if (src_text != unsafe{String.fromUtf8Unchecked(decrypt_text)}) {
            return -1
        }
    }catch(e: CryptoException) {
        println(e.toString())
        return -1
    }
    
    println("Test Ok!")
    return 0
}


