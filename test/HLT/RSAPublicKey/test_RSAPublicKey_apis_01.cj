//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from encoding import hex.*
from crypto4cj import rsacj.*
@Test
public class TestRSAPublicKey01{
    /***
        public func getPublicKey(): Array<UInt8>
        public func getN(): Array<UInt8>
        public func getE(): Array<UInt8>
        public func getSize(): Int32
        测试场景:与设置时保持一致
    ***/
    public var n=Array<UInt8>()
    public var e=Array<UInt8>()
    public var d=Array<UInt8>()
    public var p=Array<UInt8>()
    public var q=Array<UInt8>()
    public var dmp=Array<UInt8>()
    public var dmq=Array<UInt8>()
    public var iqmp=Array<UInt8>()
    public override func beforeAll(): Unit {
        var rsaPriKey=RSA.generateKey(1024)
        n=rsaPriKey.getN()
        e=rsaPriKey.getE()
        d=rsaPriKey.getD()
        p=rsaPriKey.getP()
        q=rsaPriKey.getQ()
        dmp=rsaPriKey.getDmp()
        dmq=rsaPriKey.getDmq()
        iqmp=rsaPriKey.getIqmp()
        rsaPriKey.free()
    }
    @TestCase
    public func testRSAPublicKey01getPublicKey01():Unit{
         var prikey=RSA.setKey(n,e,d,p,q,dmp,dmq,iqmp)
         var pubKey_arr=prikey.getPublicKey()
         var pubKey=RSA.setPublicKey(pubKey_arr)
         @Assert(pubKey.getN(),n)
         @Assert(pubKey.getE(),e)
         @Assert(pubKey.getSize(),prikey.getSize())
    }
    @TestCase
    public func testRSAPublicKey01getPublicKey02():Unit{
         var prikey=RSA.setKey(n,e,d,p,q,dmp,dmq,iqmp)
         var pubKey_arr=prikey.getPublicKey()
         var pubKey=RSA.setPublicKey(pubKey_arr)
         @Assert(pubKey.getPublicKey(),pubKey_arr)
    }
}