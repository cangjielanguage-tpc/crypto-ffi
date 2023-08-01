//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj

from crypto4cj import rsacj.*
from crypto4cj import digestcj.*
from crypto4cj import symmetrycj.*

@Test
public class TestRSA01{
    /***
        public static func sign(types: DigestType, data: Array<UInt8>, rsa: RSAPrivateKey): Array<UInt8>
        public static func verify(types: DigestType, data: Array<UInt8>, sigRet: Array<UInt8>, rsa: RSAPublicKey): Unit
        测试场景:加签的结果来验签-正常流程
    ***/
    public var type_all_legal=Array<DigestType>([DigestType.md4,
                                           DigestType.md5,
                                           DigestType.blake2b512,
                                           DigestType.blake2s256,
                                           DigestType.sha1,
                                           DigestType.sha224,
                                           DigestType.sha256,
                                           DigestType.sha384,
                                           DigestType.sha512,
                                           DigestType.sha512_224,
                                           DigestType.sha512_256,
                                           DigestType.sha3_224,
                                           DigestType.sha3_256,
                                           DigestType.sha3_384,
                                           DigestType.sha3_512,
                                           DigestType.shake128,
                                           DigestType.shake256,
                                           DigestType.mdc2,
                                           DigestType.ripemd160,
                                           DigestType.whirlpool,
                                           DigestType.sm3])
    public var type_all_illegal=Array<DigestType>([DigestType.mdNull,DigestType.md5_sha1])
    @TestCase
    public func testRSA01SignVerify0101():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let datas="test".toUtf8Array()
        var flag=1
        for(index in 0..type_all_legal.size){
            let act_sign=RSA.sign(type_all_legal[index],datas,rsaPriKey)
            flag=1
            try{
                RSA.verify(type_all_legal[index],datas,act_sign,rsaPubKey)
            }catch(e:Exception){
                flag=0
            }
            @Assert(flag,1)
        }
        rsaPriKey.free()
        rsaPubKey.free()
    }
    @TestCase
    public func testRSA01SignVerify0102():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let datas="test".toUtf8Array()
        var flag=1
        for(index in 0..type_all_illegal.size){
            flag=1
            try{
                RSA.sign(type_all_illegal[index],datas,rsaPriKey)
            }catch(e:Exception){
                if(e.toString().contains("rsa sign error")){
                    flag=0
                }
            }
            @Assert(flag,0)
        }
        rsaPriKey.free()
        rsaPubKey.free()
    }
}