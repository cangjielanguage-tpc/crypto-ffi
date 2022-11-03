//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import rc4cj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*
//dependence:commonRC4.cj

/********public func rc4(key: RC4KEY, indata: Array<UInt8>, outdata: Array<UInt8>): Unit***/
@Test
public class TestRC402{
    var originStr="helloword"
    var secureStr="Dqd7cGrLT0a7"
    var key="1234567891111111"
    var rc4EnNew=RC4KEY()
    var rc4DeNew=RC4KEY()
    //初始化参数
    public override func beforeEach(): Unit{
        originStr="helloword"
        secureStr="Dqd7cGrLT0a7"
        key="1234567891111111"
        rc4EnNew=RC4KEY()
        rc4DeNew=RC4KEY()
    }
    //加解密未设置密钥
    @TestCase
    public func test_rc402_01():Unit{
        secureStr="aGVsbG93b3Jk"
        var exceptionFlag=0
        try{
            var resultEn=rc4Encrypt(rc4EnNew,originStr,originStr.size,secureStr)
        }catch(e:CryptoException){
            if(e.toString().contains("Please set the key first")){
                 exceptionFlag=1
            }
        }
        @Assert(exceptionFlag,1)
        try{
            var resultDe=rc4Decrypt(rc4DeNew,secureStr,originStr.size,originStr)
        }catch(e:CryptoException){
            if(e.toString().contains("Please set the key first")){
                 exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,2)
    }
}