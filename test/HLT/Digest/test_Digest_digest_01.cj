//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from encoding import hex.*
from crypto4cj import digestcj.*
@Test
public class TestDigest03{
    /***
        public static func digest(types: DigestType, data: Array<UInt8>): Array<UInt8>
        测试场景:数组非空,types为各枚举值
    ***/
    public var data="hello cangjie".toUtf8Array()
    @TestCase
    public func testDigest03FuncDigest01():Unit{
        var act_re=Digest.digest(DigestType.mdNull,data)
        let exp_str=""
        var exp_re=exp_str.toUtf8Array()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest02():Unit{
        var act_re=Digest.digest(DigestType.md4,data)
        let exp_str="62a84e48c9d67c932064ecdac10b32e8"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest03():Unit{
        var act_re=Digest.digest(DigestType.md5,data)
        let exp_str="fad91e18a4bee012cf6a1ae06b073eb4"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest04():Unit{
        var act_re=Digest.digest(DigestType.md5_sha1,data)
        let exp_str="fad91e18a4bee012cf6a1ae06b073eb4a543451cddfe1d43f2a027d6c6a52711f8fc1de3"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest05():Unit{
        var act_re=Digest.digest(DigestType.blake2b512,data)
        let exp_str="649a556d424492bfa5d79b910682bd0b90b5b484db596ad191bde7d0239959ac429e40d4f7589ba3e1a890141ecdb021bd6af85abb436fc593c6b469d4324d6d"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest06():Unit{
        var act_re=Digest.digest(DigestType.blake2s256,data)
        let exp_str="f785dd9971eb49f8ffd25cf34d7fb95f8c72bcdffd119d329e25fc42c589ccd2"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest07():Unit{
        var act_re=Digest.digest(DigestType.sha1,data)
        let exp_str="a543451cddfe1d43f2a027d6c6a52711f8fc1de3"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest08():Unit{
        var act_re=Digest.digest(DigestType.sha224,data)
        let exp_str="51d3876bef0e02d1b066ea605c81f3401c20e734dd1cd5636ea324a4"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest09():Unit{
        var act_re=Digest.digest(DigestType.sha256,data)
        let exp_str="979f517e6bb0adcf1a743910cf9c19747c098d5e9c2bf540dea488bcb207e3b4"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest10():Unit{
        var act_re=Digest.digest(DigestType.sha384,data)
        let exp_str="be64fa71b1d051c8d6766d542d0c69c7777e8bf5173f45e106be9b5f07ca9c82caf8b8c2990f86328b22389abbc8ca83"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest11():Unit{
        var act_re=Digest.digest(DigestType.sha512,data)
        let exp_str="77ea989ed000bc2ef56b4c6b947579e5a3b822b557ecdcabab11d1b5e9a0de66caef0339fe20477018f6606c49aa085b7a7da59958475e2a83ecf668cbd82de1"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest12():Unit{
        var act_re=Digest.digest(DigestType.sha512_224,data)
        let exp_str="6a0570af98fe61268a6d2951123574f20fcbe15da95364b2c7a3c265"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest13():Unit{
        var act_re=Digest.digest(DigestType.sha512_256,data)
        let exp_str="5df6103d0b2781e66e9f7557601852a82bd24fe36048ef69c4cc04d5196e46b6"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest14():Unit{
        var act_re=Digest.digest(DigestType.sha3_224,data)
        let exp_str="f2917fcceaf999b0953a54f5b737bfdde981b2a2b4652e507f22bcc9"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest15():Unit{
        var act_re=Digest.digest(DigestType.sha3_256,data)
        let exp_str="778c05aa4605bc6df6eadd34b55cb2b748ed6a0ca4389e24060ee958dd9f8c1a"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest16():Unit{
        var act_re=Digest.digest(DigestType.sha3_384,data)
        let exp_str="8c174a01804cfaa5a635e1cbeb624fd539ba4cdca7b5b55ff5a73bbb6d642a8093dd8ebcdd2d26976fab198ee8c092e3"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest17():Unit{
        var act_re=Digest.digest(DigestType.sha3_512,data)
        let exp_str="52071af337b9180742733361aba2c06db9995e72088440168e83648e0dc421128cad0200239b78c6cee809f2912eec9747cea32420e84f3a8b7d87f2f5c53256"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest18():Unit{
        var act_re=Digest.digest(DigestType.shake128,data)
        let exp_str="ec4bb9cd765af9be6c453e27c75da51b"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest19():Unit{
        var act_re=Digest.digest(DigestType.shake256,data)
        let exp_str="e535937f23b5f539ef4fb1b7ef9ee8d8f9cdc8171df0984d53ca779eaf55d332"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest20():Unit{
        var act_re=Digest.digest(DigestType.mdc2,data)
        let exp_str="dff6289da81795ddb66d900ec14d01a6"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest21():Unit{
        var act_re=Digest.digest(DigestType.ripemd160,data)
        let exp_str="a884849db48631696098c0c5f82e0affe2d1ac67"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest22():Unit{
        var act_re=Digest.digest(DigestType.whirlpool,data)
        let exp_str="d9c51d52e151f67613098f43ad7c5e74cc293105b9dda3d73468226373c1587a8bb3611463be245cc27e6c5ec7a05efed40d6616d581df63821999f53b558f6a"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
    @TestCase
    public func testDigest03FuncDigest23():Unit{
        var act_re=Digest.digest(DigestType.sm3,data)
        let exp_str="ad1264b22b48408e942b5384f7f09bc4b22c07d9e96aebc8c48006bcc1e218ce"
        var exp_re=fromHexString(exp_str).getOrThrow()
        @Assert(exp_re,act_re)
    }
}