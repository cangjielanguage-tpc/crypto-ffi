//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from crypto4cj import symmetrycj.*
from encoding import hex.*
@Test
public class TestDES03{
    /***
        public static func encrypt(cipher: CIPHER,input: Array<UInt8>,key: Array<UInt8>,iv: Array<UInt8>): Array<UInt8>
        public static func decrypt(cipher: CIPHER,input: Array<UInt8>,key: Array<UInt8>,iv: Array<UInt8>): Array<UInt8>
        测试场景:DES 三重加密解密算法
               input为空,key.size==24,iv.size!=8 ,加密异常
    ***/

    let input=Array<UInt8>()
    let key="000000000000000000000000".toUtf8Array()
    let iv=Array<UInt8>()

    @TestCase
    public func testDes03Encrypt0101():Unit{
        let cipher=DES.desEde3
        var flag=0
        try{
            DES.encrypt(cipher,input,key,iv)
        }catch(e:Exception){
            if(e.toString().contains("Please enter an 8-byte iv")){
                flag=1
            }
        }
        @Assert(flag,1)
    }
}