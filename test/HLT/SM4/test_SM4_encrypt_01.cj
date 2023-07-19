//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from crypto4cj import symmetrycj.*
from encoding import hex.*
@Test
public class TestSM401{
    /***
        public static func encrypt(cipher: CIPHER,input: Array<UInt8>,key: Array<UInt8>,iv: Array<UInt8>): Array<UInt8>
        public static func decrypt(cipher: CIPHER,input: Array<UInt8>,key: Array<UInt8>,iv: Array<UInt8>): Array<UInt8>
        测试场景:SM4
               input为空,key.size==16,iv.size!=16 ,cipher各类加密方式均正常
    ***/

    let input=Array<UInt8>()
    let key="0000000000000000".toUtf8Array()
    let iv="00000000".toUtf8Array()

    @TestCase
    public func testSM401Encrypt0101():Unit{
        let cipher=SM4.sm4Ecb
        var flag=0
        try{
            SM4.encrypt(cipher,input,key,iv)
        }catch(e:Exception){
            if(e.toString().contains("Please enter an 16-byte key or iv")){
                flag=1
            }
        }
        @Assert(flag,1)
    }
}