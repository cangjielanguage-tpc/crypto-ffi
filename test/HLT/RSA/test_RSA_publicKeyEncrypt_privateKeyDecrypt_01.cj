//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj

from crypto4cj import rsacj.*
from crypto4cj import symmetrycj.*

@Test
public class TestRSA01{
    /***
        public static func publicKeyEncrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPublicKey): Array<UInt8>
        public static func privateKeyDecrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPrivateKey): Array<UInt8>
        测试场景:inside为空不为空,padding为各枚举值
    ***/

    @TestCase
    public func testRSA01PublicKeyEncryptPrivateKeyDecrypt01():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let padding=PADDING.RSA_PKCS1_PADDING
        let inside="hello Canejie".toUtf8Array()
        var act_Encrypt=RSA.publicKeyEncrypt(inside,padding,rsaPubKey)
        var act_Decrypt=RSA.privateKeyDecrypt(act_Encrypt,padding,rsaPriKey)
        @Assert(act_Decrypt,inside)
        rsaPriKey.free()
        rsaPubKey.free()
    }
    @TestCase
    public func testRSA01PublicKeyEncryptPrivateKeyDecrypt02():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let padding=PADDING.RSA_PKCS1_PADDING
        let inside="".toUtf8Array()
        var act_Encrypt=RSA.publicKeyEncrypt(inside,padding,rsaPubKey)
        var act_Decrypt=RSA.privateKeyDecrypt(act_Encrypt,padding,rsaPriKey)
        @Assert(act_Decrypt,inside)
        rsaPriKey.free()
        rsaPubKey.free()
    }
    @TestCase
    public func testRSA01PublicKeyEncryptPrivateKeyDecrypt03():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let padding=PADDING.RSA_NO_PADDING
        let inside="hello Canejie".toUtf8Array()
        var act_Encrypt=RSA.publicKeyEncrypt(inside,padding,rsaPubKey)
        var act_Decrypt=RSA.privateKeyDecrypt(act_Encrypt,padding,rsaPriKey)
        @Assert(act_Decrypt,inside)
        rsaPriKey.free()
        rsaPubKey.free()
    }
    @TestCase
    public func testRSA01PublicKeyEncryptPrivateKeyDecrypt04():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let padding=PADDING.RSA_PKCS1_OAEP_PADDING
        let inside="hello Canejie".toUtf8Array()
        var act_Encrypt=RSA.publicKeyEncrypt(inside,padding,rsaPubKey)
        var act_Decrypt=RSA.privateKeyDecrypt(act_Encrypt,padding,rsaPriKey)
        @Assert(act_Decrypt,inside)
        rsaPriKey.free()
        rsaPubKey.free()
    }
    @TestCase
    public func testRSA01PublicKeyEncryptPrivateKeyDecrypt05():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let padding=PADDING.RSA_X931_PADDING
        let inside="hello Canejie".toUtf8Array()
        var flag=1
        try{
            RSA.publicKeyEncrypt(inside,padding,rsaPubKey)
        }catch(e:Exception){
            if(e.toString().contains("RSA_public_encrypt error")){
                flag=0
            }
        }
        @Assert(flag,0)
    }

}