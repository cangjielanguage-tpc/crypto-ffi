//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import rc4cj.*
from crypto4cj import utils.*
from encoding import hex.*
from encoding import base64.*
//dependence:commonRC4.cj
/********public func rc4setRC4Key(key: RC4KEY, data: Array<UInt8>): Unit********/
@Test
public class TestRC403{
    var originStr="helloword"
    var secureStr="Dqd7cGrLT0a7"
    var key="1234567891111111"
    var rc4En=RC4KEY()
    var rc4De=RC4KEY()
    //初始化参数
    public override func beforeEach(): Unit{
        originStr="helloword"
        secureStr="Dqd7cGrLT0a7"
        key="1234567891111111"
        rc4En=RC4KEY()
        rc4De=RC4KEY()
    }
    //加解密秘钥为空
    @TestCase
    public func test_rc403_01():Unit{
        key=""
        var rc4En=RC4KEY()
        secureStr="aGVsbG93b3Jk"
        var exceptionFlag=0
        try{
            setRC4Key(rc4En,key)
        }catch(e:CryptoException){
            if(e.toString().contains(" Key length is greater than 0")){
                 exceptionFlag=1
            }
        }
        @Assert(exceptionFlag,1)
        var rc4De=RC4KEY()
        try{
            setRC4Key(rc4De,key)
        }catch(e:CryptoException){
            if(e.toString().contains(" Key length is greater than 0")){
                 exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,2)
    }
    //加解密秘钥长度为1
    @TestCase
    public func test_rc403_02():Unit{
        key="1"
        secureStr="CH+uAfgwhQAQ"
        setRC4Key(rc4En,key)
        var resultEn=rc4Encrypt(rc4En,originStr,originStr.size,secureStr)
        @Assert(resultEn,0)

        setRC4Key(rc4De,key)
        var resultDe=rc4Decrypt(rc4De,secureStr,originStr.size,originStr)
        @Assert(resultDe,0)
    }
    //加解密秘钥长度为256
    @TestCase
    public func test_rc403_03():Unit{
        key="123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678"
        secureStr="05ZVuGbGsdWU"
        setRC4Key(rc4En,key)
        var resultEn=rc4Encrypt(rc4En,originStr,originStr.size,secureStr)
        @Assert(resultEn,0)

        setRC4Key(rc4De,key)
        var resultDe=rc4Decrypt(rc4De,secureStr,originStr.size,originStr)
        @Assert(resultDe,0)
    }
    //加解密秘钥长度为257
    @TestCase
    public func test_rc403_04():Unit{
        key="1234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456781234567812345678123456788"
        secureStr="05ZVuGbGsdWU"
        setRC4Key(rc4En,key)
        var resultEn=rc4Encrypt(rc4En,originStr,originStr.size,secureStr)
        @Assert(resultEn,0)
        setRC4Key(rc4De,key)
        var resultDe=rc4Decrypt(rc4De,secureStr,originStr.size,originStr)
        @Assert(resultDe,0)
    }
}