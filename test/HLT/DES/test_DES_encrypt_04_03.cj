//3rd_party_lib:crypto-ffi/build/crypto_ffi
//3rd_party_lib_ohos:crypto_ffi/build/aarch64-linux-ohos/crypto_ffi
import crypto_ffi.symmetrycj.*
import stdx.encoding.hex.*
@Test
public class TestDES04{
    /***
        public static func encrypt(cipher: CIPHER,input: Array<UInt8>,key: Array<UInt8>,iv: Array<UInt8>): Array<UInt8>
        public static func decrypt(cipher: CIPHER,input: Array<UInt8>,key: Array<UInt8>,iv: Array<UInt8>): Array<UInt8>
        测试场景:DESX 加密解密算法
               input非空,key.size!=24,iv.size==8 ,异常，密钥长度必须是24
    ***/

    let input="hello world".toArray()
    let key=Array<UInt8>(12,repeat:0)
    let iv="00000000".toArray()

    @TestCase
     public func testDes04Encrypt0301():Unit{
        let cipher=DES.desxCbc
        var flag=0
        try{
            DES.encrypt(cipher,input,key,iv)
        }catch(e:Exception){
            if(e.toString().contains("Please enter an 24-byte key")){
                flag=1
            }
        }
        @Assert(flag,1)
    }
}