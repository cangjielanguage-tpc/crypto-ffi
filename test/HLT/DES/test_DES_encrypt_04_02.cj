//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from crypto4cj import symmetrycj.*
from encoding import hex.*
@Test
public class TestDES04{
    /***
        public static func encrypt(cipher: CIPHER,input: Array<UInt8>,key: Array<UInt8>,iv: Array<UInt8>): Array<UInt8>
        public static func decrypt(cipher: CIPHER,input: Array<UInt8>,key: Array<UInt8>,iv: Array<UInt8>): Array<UInt8>
        测试场景:DESX 加密解密算法
               input非空,key.size==24,iv.size==8 ,cipher各类加密方式均正常
    ***/

    let input="hello world".toUtf8Array()
    let key="000000000000000000000000".toUtf8Array()
    let iv="00000000".toUtf8Array()

    @TestCase
    public func testDes04Encrypt0201():Unit{
        let cipher=DES.desxCbc
        let re_en_act=DES.encrypt(cipher,input,key,iv)
        let exp_en_act=fromHexString("16254095b8b1deb1e24f451fac959b46").getOrThrow()
        @Assert(re_en_act,exp_en_act)
        let re_de_act=DES.decrypt(cipher,exp_en_act,key,iv)
        let exp_de_act=input
        @Assert(re_de_act,exp_de_act)
    }
}