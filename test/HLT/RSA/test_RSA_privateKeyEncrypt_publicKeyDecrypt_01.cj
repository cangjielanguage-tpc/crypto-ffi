//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj

from crypto4cj import rsacj.*
from crypto4cj import symmetrycj.*

@Test
public class TestRSA01{
    /***
        public static func privateKeyEncrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPrivateKey): Array<UInt8>
        public static func publicKeyDecrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPublicKey): Array<UInt8>
        测试场景:inside为空不为空,padding为各枚举值
    ***/

    @TestCase
    public func testRSA01PrivateKeyEncryptPublicKeyDecrypt01():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let padding=PADDING.RSA_PKCS1_PADDING
        let inside="hello Canejie".toUtf8Array()
        var act_Encrypt=RSA.privateKeyEncrypt(inside,padding,rsaPriKey)
        var act_Decrypt=RSA.publicKeyDecrypt(act_Encrypt,padding,rsaPubKey)
        @Assert(act_Decrypt,inside)
        rsaPriKey.free()
        rsaPubKey.free()
    }
    @TestCase
    public func testRSA01PrivateKeyEncryptPublicKeyDecrypt02():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let padding=PADDING.RSA_PKCS1_PADDING
        let inside="".toUtf8Array()
        var act_Encrypt=RSA.privateKeyEncrypt(inside,padding,rsaPriKey)
        var act_Decrypt=RSA.publicKeyDecrypt(act_Encrypt,padding,rsaPubKey)
        @Assert(act_Decrypt,inside)
        rsaPriKey.free()
        rsaPubKey.free()
    }
    @TestCase
    public func testRSA01PrivateKeyEncryptPublicKeyDecrypt03():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let padding=PADDING.RSA_NO_PADDING
        let inside="hello Canejie".toUtf8Array()
        var act_Encrypt=RSA.privateKeyEncrypt(inside,padding,rsaPriKey)
        var act_Decrypt=RSA.publicKeyDecrypt(act_Encrypt,padding,rsaPubKey)
        @Assert(act_Decrypt,inside)
        rsaPriKey.free()
        rsaPubKey.free()
    }
    @TestCase
    public func testRSA01PrivateKeyEncryptPublicKeyDecrypt04():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let padding=PADDING.RSA_PKCS1_OAEP_PADDING
        let inside="hello Canejie".toUtf8Array()
        var flag=1
        try{
            RSA.privateKeyEncrypt(inside,padding,rsaPriKey)
        }catch(e:Exception){
            if(e.toString().contains("RSA_private_encrypt error")){
                flag=0
            }
        }
        @Assert(flag,0)
        rsaPriKey.free()
    }
    @TestCase
    public func testRSA01PrivateKeyEncryptPublicKeyDecrypt05():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let padding=PADDING.RSA_X931_PADDING
        let inside="hello Canejie".toUtf8Array()
        var act_Encrypt=RSA.privateKeyEncrypt(inside,padding,rsaPriKey)
        var act_Decrypt=RSA.publicKeyDecrypt(act_Encrypt,padding,rsaPubKey)
        @Assert(act_Decrypt,inside)
        rsaPriKey.free()
        rsaPubKey.free()
    }
}