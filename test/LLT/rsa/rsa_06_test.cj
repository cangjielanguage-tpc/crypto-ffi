// DEPENDENCE: rsa_06_test_pri.pem
// DEPENDENCE: rsa_06_test_pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from cryptocj import sha1cj.*
from std import os.posix.*
from std import fs.*
from std import collection.*

//私钥签名 SHA1withRSA
/*
*  @param   [in] filename 证书路径
*  @param   [in] src 待签名源数据
*  @param   [out] sign 签名
*  @return   [out] sign 签名长度
*/
func rsaPriSign(filename: String, src: Array<UInt8>, sign: Array<UInt8>): Int32 {
    var uchash = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0) //计算的摘要
    let rsa: RSA = pemReadRsaPri(filename, false)
    sha1(src, uchash)

    let (ret, signlen) = rsaSign(NID_sha1, uchash, UInt32(SHA_DIGEST_LENGTH), sign, rsa)
    if (ret == -1) {
        println("rsaSign error!")
        rsaFree(rsa)
        return -1
    }
    rsaFree(rsa)
    return Int32(signlen)
}

//公钥签名验证 SHA1withRSA
/*
*  @param   [in] src 待验签源数据
*  @param   [in] filename 证书路径
*  @param   [in] sign 签名
*  @param   [in] sign 签名长度
*  @return  - 返回0成功，非0失败
*/
func rsaPubVerify(filename: String, src: Array<UInt8>, sign: Array<UInt8>, signlen: Int32): Int32 {
    var uchash = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0) //计算的摘要
    println(filename)
    // 注意-------使用第1种格式的公钥进行解密
    let rsa: RSA = pemReadRsaPub(filename, false, 1) 

    //使用的SHA1计算摘要，若是其他算法则替换成对应的函数
    sha1(src, uchash)

    //计算签名，前三个参数传入SHA1对应的参数
    let ret = rsaVerify(NID_sha1, uchash, UInt32(SHA_DIGEST_LENGTH), sign, UInt32(signlen), rsa)
    if (ret != 1) {
        println("rsaVerify error!")
        rsaFree(rsa)
        return -1
    }

    // 释放内存  
    rsaFree(rsa)
    return 0
}

main() {  
    // 原始明文  
    let src_text: String = "test begin\n this is an rsa test example!!! "//this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! this is an rsa test example!!! \ntest end"
    var path: String = getcwd()
    let pri_key: String = "${path}/rsa_06_test_pri.pem"
    let pub_key: String = "${path}/rsa_06_test_pub.pem"
    let src: Array<UInt8> = src_text.toUtf8Array()
    var sign = Array<UInt8>(src.size * 2, item: 0)
    let signlen = rsaPriSign(pri_key, src, sign)
    if (signlen <= 0) {
        return 1
    }
    let ret = rsaPubVerify(pub_key, src, sign, signlen)
    if (ret != 0) {
        return -1
    }
    println("Test Ok!")
    return 0
}


