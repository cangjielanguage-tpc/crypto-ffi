//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from encoding import hex.*
from crypto4cj import rsacj.*
@Test
public class TestRSAPrivateKey01{
    /***
        public func getN(): Array<UInt8>
        public func getE(): Array<UInt8>
        public func getD(): Array<UInt8>
        public func getP(): Array<UInt8>
        public func getQ(): Array<UInt8>
        public func getDmp(): Array<UInt8>
        public func getDmq(): Array<UInt8>
        public func getIqmp(): Array<UInt8>
        public func getSize(): Int32
        测试场景:与设置私钥时值保持一致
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
    public func testRSAPrivateKey01Apis01():Unit{
         var prikey=RSA.setKey(n,e,d,p,q,dmp,dmq,iqmp)
         @Assert(prikey.getN(),n)
         @Assert(prikey.getE(),e)
         @Assert(prikey.getD(),d)
         @Assert(prikey.getP(),p)
         @Assert(prikey.getQ(),q)
         @Assert(prikey.getDmp(),dmp)
         @Assert(prikey.getDmq(),dmq)
         @Assert(prikey.getIqmp(),iqmp)
         @Assert(prikey.getSize(),Int32(128))
         prikey.free()
    }
}