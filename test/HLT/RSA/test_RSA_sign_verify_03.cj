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
        测试场景: sigRet为非加签结果
    ***/

    @TestCase
    public func testRSA01SignVerify0301():Unit{
        let rsaPriKey=RSA.generateKey(1024)
        let rsaPubKey=RSA.setPublicKey(rsaPriKey.getPublicKey())
        let types=DigestType.md4
        let datas="".toUtf8Array()
        var act_sign="have did't sign".toUtf8Array()
        var flag=1
        try{
            RSA.verify(types,datas,act_sign,rsaPubKey)
        }catch(e:Exception){
            if(e.toString().contains("rsa verify error")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
}