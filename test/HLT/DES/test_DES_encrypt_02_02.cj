//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from crypto4cj import symmetrycj.*
from encoding import hex.*
@Test
public class TestDES0202{
    /***
        public static func encrypt(cipher: CIPHER,input: Array<UInt8>,key: Array<UInt8>,iv: Array<UInt8>): Array<UInt8>
        public static func decrypt(cipher: CIPHER,input: Array<UInt8>,key: Array<UInt8>,iv: Array<UInt8>): Array<UInt8>
        测试场景:DES 两重加密解密算法
            input非空,key.size==16,iv.size==8 ,cipher各类加密方式均正常
    ***/

    let input="hello world".toUtf8Array()
    let key="0000000000000000".toUtf8Array()
    let iv="00000000".toUtf8Array()

    @TestCase
    public func testDes02Encrypt0201():Unit{
        let cipher=DES.desEde
        let re_en_act=DES.encrypt(cipher,input,key,iv)
        let exp_en_act=fromHexString("261570a58881ee81b2fb1eeab5ba6a5e").getOrThrow()
        @Assert(re_en_act,exp_en_act)
        let re_de_act=DES.decrypt(cipher,exp_en_act,key,iv)
        let exp_de_act=input
        @Assert(re_de_act,exp_de_act)
    }
    @TestCase
    public func testDes02Encrypt0202():Unit{
        let cipher=DES.desEdeEcb
        let re_en_act=DES.encrypt(cipher,input,key,iv)
        let exp_en_act=fromHexString("261570a58881ee81b2fb1eeab5ba6a5e").getOrThrow()
        @Assert(re_en_act,exp_en_act)
        let re_de_act=DES.decrypt(cipher,exp_en_act,key,iv)
        let exp_de_act=input
        @Assert(re_de_act,exp_de_act)
    }
    @TestCase
    public func testDes02Encrypt0203():Unit{
        let cipher=DES.desEdeCfb64
        let re_en_act=DES.encrypt(cipher,input,key,iv)
        let exp_en_act=fromHexString("9c1ed80e1c9129daf467a1").getOrThrow()
        @Assert(re_en_act,exp_en_act)
        let re_de_act=DES.decrypt(cipher,exp_en_act,key,iv)
        let exp_de_act=input
        @Assert(re_de_act,exp_de_act)
    }
    @TestCase
    public func testDes02Encrypt0204():Unit{
        let cipher=DES.desEdeOfb
        let re_en_act=DES.encrypt(cipher,input,key,iv)
        let exp_en_act=fromHexString("9c1ed80e1c9129da226448").getOrThrow()
        @Assert(re_en_act,exp_en_act)
        let re_de_act=DES.decrypt(cipher,exp_en_act,key,iv)
        let exp_de_act=input
        @Assert(re_de_act,exp_de_act)
    }
    @TestCase
    public func testDes02Encrypt0205():Unit{
        let cipher=DES.desEdeCbc
        let re_en_act=DES.encrypt(cipher,input,key,iv)
        let exp_en_act=fromHexString("64e824e559e39f5d0ce1f8dcc14416a3").getOrThrow()
        @Assert(re_en_act,exp_en_act)
        let re_de_act=DES.decrypt(cipher,exp_en_act,key,iv)
        let exp_de_act=input
        @Assert(re_de_act,exp_de_act)
    }
}