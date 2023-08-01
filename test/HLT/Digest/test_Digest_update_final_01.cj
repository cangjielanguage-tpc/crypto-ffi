//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj

from encoding import hex.*
from crypto4cj import digestcj.*

@Test
public class TestDigest01{
    /***
        public init(types: DigestType)
        public func update(data: Array<UInt8>): Unit
        public func final(): Array<UInt8>
        测试场景:数组为空,types为各枚举值
    ***/
    public var data=Array<UInt8>()
    @TestCase
    public func testDigest01UpdateFinal01():Unit{
        var digestType=Digest(DigestType.mdNull)
        digestType.update(data)
        let exp_str=""
        var exp_re=exp_str.toUtf8Array()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal02():Unit{
        var digestType=Digest(DigestType.md4)
        digestType.update(data)
        let exp_str="31d6cfe0d16ae931b73c59d7e0c089c0"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal03():Unit{
        var digestType=Digest(DigestType.md5)
        digestType.update(data)
        let exp_str="d41d8cd98f00b204e9800998ecf8427e"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal04():Unit{
        var digestType=Digest(DigestType.md5_sha1)
        digestType.update(data)
        let exp_str="d41d8cd98f00b204e9800998ecf8427eda39a3ee5e6b4b0d3255bfef95601890afd80709"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal05():Unit{
        var digestType=Digest(DigestType.blake2b512)
        digestType.update(data)
        let exp_str="786a02f742015903c6c6fd852552d272912f4740e15847618a86e217f71f5419d25e1031afee585313896444934eb04b903a685b1448b755d56f701afe9be2ce"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal06():Unit{
        var digestType=Digest(DigestType.blake2s256)
        digestType.update(data)
        let exp_str="69217a3079908094e11121d042354a7c1f55b6482ca1a51e1b250dfd1ed0eef9"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal07():Unit{
        var digestType=Digest(DigestType.sha1)
        digestType.update(data)
        let exp_str="da39a3ee5e6b4b0d3255bfef95601890afd80709"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal08():Unit{
        var digestType=Digest(DigestType.sha224)
        digestType.update(data)
        let exp_str="d14a028c2a3a2bc9476102bb288234c415a2b01f828ea62ac5b3e42f"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal09():Unit{
        var digestType=Digest(DigestType.sha256)
        digestType.update(data)
        let exp_str="e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal10():Unit{
        var digestType=Digest(DigestType.sha384)
        digestType.update(data)
        let exp_str="38b060a751ac96384cd9327eb1b1e36a21fdb71114be07434c0cc7bf63f6e1da274edebfe76f65fbd51ad2f14898b95b"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal11():Unit{
        var digestType=Digest(DigestType.sha512)
        digestType.update(data)
        let exp_str="cf83e1357eefb8bdf1542850d66d8007d620e4050b5715dc83f4a921d36ce9ce47d0d13c5d85f2b0ff8318d2877eec2f63b931bd47417a81a538327af927da3e"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal12():Unit{
        var digestType=Digest(DigestType.sha512_224)
        digestType.update(data)
        let exp_str="6ed0dd02806fa89e25de060c19d3ac86cabb87d6a0ddd05c333b84f4"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal13():Unit{
        var digestType=Digest(DigestType.sha512_256)
        digestType.update(data)
        let exp_str="c672b8d1ef56ed28ab87c3622c5114069bdd3ad7b8f9737498d0c01ecef0967a"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal14():Unit{
        var digestType=Digest(DigestType.sha3_224)
        digestType.update(data)
        let exp_str="6b4e03423667dbb73b6e15454f0eb1abd4597f9a1b078e3f5b5a6bc7"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal15():Unit{
        var digestType=Digest(DigestType.sha3_256)
        digestType.update(data)
        let exp_str="a7ffc6f8bf1ed76651c14756a061d662f580ff4de43b49fa82d80a4b80f8434a"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal16():Unit{
        var digestType=Digest(DigestType.sha3_384)
        digestType.update(data)
        let exp_str="0c63a75b845e4f7d01107d852e4c2485c51a50aaaa94fc61995e71bbee983a2ac3713831264adb47fb6bd1e058d5f004"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal17():Unit{
        var digestType=Digest(DigestType.sha3_512)
        digestType.update(data)
        let exp_str="a69f73cca23a9ac5c8b567dc185a756e97c982164fe25859e0d1dcc1475c80a615b2123af1f5f94c11e3e9402c3ac558f500199d95b6d3e301758586281dcd26"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal18():Unit{
        var digestType=Digest(DigestType.shake128)
        digestType.update(data)
        let exp_str="7f9c2ba4e88f827d616045507605853e"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal19():Unit{
        var digestType=Digest(DigestType.shake256)
        digestType.update(data)
        let exp_str="46b9dd2b0ba88d13233b3feb743eeb243fcd52ea62b81b82b50c27646ed5762f"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal20():Unit{
        var digestType=Digest(DigestType.mdc2)
        digestType.update(data)
        let exp_str="52525252525252522525252525252525"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal21():Unit{
        var digestType=Digest(DigestType.ripemd160)
        digestType.update(data)
        let exp_str="9c1185a5c5e9fc54612808977ee8f548b2258d31"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal22():Unit{
        var digestType=Digest(DigestType.whirlpool)
        digestType.update(data)
        let exp_str="19fa61d75522a4669b44e39c1d2e1726c530232130d407f89afee0964997f7a73e83be698b288febcf88e3e03c4f0757ea8964e59b63d93708b138cc42a66eb3"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest01UpdateFinal23():Unit{
        var digestType=Digest(DigestType.sm3)
        digestType.update(data)
        let exp_str="1ab21d8355cfa17f8e61194831e81a8f22bec8c728fefb747ed035eb5082aa2b"
        var exp_re=fromHexString(exp_str).getOrThrow()
        var act_re=digestType.final()
        @Assert(exp_re,act_re)
    }

}