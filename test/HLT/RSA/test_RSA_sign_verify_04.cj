//3rd_party_lib:crypto-ffi/build/crypto_ffi
//3rd_party_lib_ohos:crypto_ffi/build/aarch64-linux-ohos/crypto_ffi

import crypto_ffi.rsacj.*
import crypto_ffi.digestcj.*
import crypto_ffi.symmetrycj.*

@Test
public class TestRSA01{
    /***
        public static func sign(types: DigestType, data: Array<UInt8>, rsa: RSAPrivateKey): Array<UInt8>
        public static func verify(types: DigestType, data: Array<UInt8>, sigRet: Array<UInt8>, rsa: RSAPublicKey): Unit
        测试场景: 加签,验签,types不一致
    ***/

    @TestCase
    public func testRSA01SignVerify0401():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let sign_type=DigestType.md5
        let verify_type=DigestType.md4
        let datas="".toArray()
        var act_sign=RSA.sign(sign_type,datas,rsaPriKey)
        var flag=1
        try{
            RSA.verify(verify_type,datas,act_sign,rsaPubKey)
        }catch(e:Exception){
            if(e.toString().contains("rsa verify error")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
}