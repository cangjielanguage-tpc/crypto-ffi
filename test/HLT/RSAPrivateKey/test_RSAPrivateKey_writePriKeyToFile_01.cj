//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from encoding import hex.*
from crypto4cj import rsacj.*
from crypto4cj import symmetrycj.*
from std import math.*
from std import fs.*
from std import time.*
from encoding import base64.*
@Test
public class TestRSAPrivateKey01{
    /***
        public func writePriKeyToFile(f: String, enc!: CIPHER = CIPHER(0), password!: String = ""): Unit
        测试场景:file存在是/否,enc是/否,password是/否
    ***/

    @TestCase
    public func testRSAPrivateKey01WritePriKeyToFile01():Unit{
        var rsaPriKey=RSA.generateKey(1024)
        var exp_priKey=toBase64String(rsaPriKey.getPrivateKey())
        var fileName=DateTime.now().nanosecond.toString()+"Prikey.txt"
        rsaPriKey.writePriKeyToFile(fileName)
        @Assert(File.exists(fileName),true)
        rsaPriKey.writePriKeyToFile(fileName)
        var act_priKey=File(fileName,OpenOption.Open(true, false)).readToEnd()
        @Assert(act_priKey.size>exp_priKey.size,true)
        rsaPriKey.free()
    }
    @TestCase
    public func testRSAPrivateKey01WritePriKeyToFile02():Unit{
        var rsaPriKey=RSA.generateKey(1024)
        var exp_priKey=rsaPriKey.getPrivateKey()
        var fileName=DateTime.now().nanosecond.toString()+"Prikey.txt"
        var encs=Array<CIPHER>([SM4.sm4Cbc,SM4.sm4Cfb128,SM4.sm4Ofb,SM4.sm4Ctr,
                                DES.desCbc,DES.desCfb64,DES.desCfb1,DES.desCfb8,DES.desOfb,
                                DES.desEdeCfb64,DES.desEdeOfb,DES.desEdeCbc,
                                DES.desEde3Cfb64,DES.desEde3Cfb1,
                                DES.desEde3Cfb8,DES.desEde3Ofb,DES.desEde3Cbc,DES.desxCbc])
        for (index in 0..encs.size){
            fileName=DateTime.now().nanosecond.toString()+"Prikey.txt"
            @Assert(File.exists(fileName),false)
            rsaPriKey.writePriKeyToFile(fileName,enc:encs[index],password:"mypasswd")
            let act_rsa_priKey=RSA.readPriKeyfromFile(fileName,password:"mypasswd")
            let act_priKey=act_rsa_priKey.getPrivateKey()
            @Assert(act_priKey,exp_priKey)
        }
        rsaPriKey.free()
    }
    @TestCase
    public func testRSAPrivateKey01WritePriKeyToFile03():Unit{
        var rsaPriKey=RSA.generateKey(1024)
        var fileName=DateTime.now().nanosecond.toString()+"Prikey.txt"
        var illegal_encs=Array<CIPHER>([SM4.sm4Ecb,SM4.sm4Ecb,DES.desEcb,DES.desEde,DES.desEde3Ecb,DES.desEde3,DES.desEdeEcb])
        var flag=1
        for (index in 0..illegal_encs.size){
            fileName=DateTime.now().nanosecond.toString()+"Prikey.txt"
            flag=1
            try{
                rsaPriKey.writePriKeyToFile(fileName,enc:illegal_encs[index],password:"mypasswd")
            }catch(e:Exception){
                if(e.toString().contains("PEM_write_bio_RSAPrivateKey error")){
                    flag=0
                }
            }
            @Assert(flag,0)
        }
        rsaPriKey.free()
    }
}