//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj

from crypto4cj import rsacj.*
from crypto4cj import symmetrycj.*

@Test
public class TestRSA01{
    /***
        public static func publicKeyEncrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPublicKey): Array<UInt8>
        public static func publicKeyDecrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPublicKey): Array<UInt8>
        测试场景:不合法的使用方式-公钥同时加解密
    ***/

    @TestCase
    public func testRSA01PublicKeyEncryptPublicKeyDecrypt01():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let padding=PADDING.RSA_PKCS1_PADDING
        let inside="hello Canejie".toUtf8Array()
        var act_Encrypt=RSA.publicKeyEncrypt(inside,padding,rsaPubKey)
        var flag=1
        try{
            RSA.publicKeyDecrypt(act_Encrypt,padding,rsaPubKey)
        }catch(e:Exception){
            if(e.toString().contains("RSA_public_decrypt error")){
                flag=0
            }
        }
        @Assert(flag,0)
        rsaPriKey.free()
        rsaPubKey.free()
    }
}