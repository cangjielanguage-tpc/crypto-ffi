//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from crypto4cj import symmetrycj.*
from encoding import hex.*
@Test
public class TestSM402{
    /***
        public static func encrypt(cipher: CIPHER,input: Array<UInt8>,key: Array<UInt8>,iv: Array<UInt8>): Array<UInt8>
        public static func decrypt(cipher: CIPHER,input: Array<UInt8>,key: Array<UInt8>,iv: Array<UInt8>): Array<UInt8>
        测试场景:SM4
            input非空,key.size==16,iv.size==16 ,cipher各类加密方式均正常
    ***/

    let input="hello world".toUtf8Array()
    let key="0000000000000000".toUtf8Array()
    let iv="0000000000000000".toUtf8Array()

    @TestCase
    public func testSM402Encrypt0201():Unit{
        let cipher=SM4.sm4Ecb
        let re_en_act=SM4.encrypt(cipher,input,key,iv)
        let exp_en_act=fromHexString("aa89bf88a70d610e3d9cf839fac7eccb").getOrThrow()
        @Assert(re_en_act,exp_en_act)
        let re_de_act=SM4.decrypt(cipher,exp_en_act,key,iv)
        let exp_de_act=input
        @Assert(re_de_act,exp_de_act)
    }
    @TestCase
    public func testSM402Encrypt0202():Unit{
        let cipher=SM4.sm4Cbc
        let re_en_act=SM4.encrypt(cipher,input,key,iv)
        let exp_en_act=fromHexString("3ce36b05916f59a9df27855522608b20").getOrThrow()
        @Assert(re_en_act,exp_en_act)
        let re_de_act=SM4.decrypt(cipher,exp_en_act,key,iv)
        let exp_de_act=input
        @Assert(re_de_act,exp_de_act)
    }
    @TestCase
    public func testSM402Encrypt0203():Unit{
        let cipher=SM4.sm4Cfb128
        let re_en_act=SM4.encrypt(cipher,input,key,iv)
        let exp_en_act=fromHexString("ebd342cf49461f74c64bfe").getOrThrow()
        @Assert(re_en_act,exp_en_act)
        let re_de_act=SM4.decrypt(cipher,exp_en_act,key,iv)
        let exp_de_act=input
        @Assert(re_de_act,exp_de_act)
    }
    @TestCase
    public func testSM402Encrypt0204():Unit{
        let cipher=SM4.sm4Ofb
        let re_en_act=SM4.encrypt(cipher,input,key,iv)
        let exp_en_act=fromHexString("ebd342cf49461f74c64bfe").getOrThrow()
        @Assert(re_en_act,exp_en_act)
        let re_de_act=SM4.decrypt(cipher,exp_en_act,key,iv)
        let exp_de_act=input
        @Assert(re_de_act,exp_de_act)
    }
    @TestCase
    public func testSM402Encrypt0205():Unit{
        let cipher=SM4.sm4Ctr
        let re_en_act=SM4.encrypt(cipher,input,key,iv)
        let exp_en_act=fromHexString("ebd342cf49461f74c64bfe").getOrThrow()
        @Assert(re_en_act,exp_en_act)
        let re_de_act=SM4.decrypt(cipher,exp_en_act,key,iv)
        let exp_de_act=input
        @Assert(re_de_act,exp_de_act)
    }
}