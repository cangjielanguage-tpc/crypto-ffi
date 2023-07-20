// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import digestcj.*
from encoding import hex.*
from std import unittest.*
from std import unittest.testmacro.*

main() {
    let testDigest = TestDigest()
    testDigest.test1()
    testDigest.test2()
    testDigest.test3()
    testDigest.test4()
    testDigest.test5()
    testDigest.test6()
    testDigest.test7()
    testDigest.test8()
    testDigest.test9()
    testDigest.test10()
    testDigest.test11()
    testDigest.test12()
    testDigest.test13()
    testDigest.test14()
    testDigest.test15()
    testDigest.test16()
    testDigest.test17()
    testDigest.test18()
    testDigest.test19()
    testDigest.test20()
    testDigest.test21()
    testDigest.test22()
    return 0
}

@Test
public class TestDigest {
    @TestCase
    public func test1(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.md5, str)
        @Assert(toHexString(res), "fc5e038d38a57032085441e7fe7010b0")
    }

    @TestCase
    public func test2(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.md4, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "793033db97268fc9ceebde269797e54b")
    }

    @TestCase
    public func test3(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.md5_sha1, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "fc5e038d38a57032085441e7fe7010b06adfb183a4a2c94a2f92dab5ade762a47889a5a1")
    }

    @TestCase
    public func test4(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.blake2b512, str)
        //// println(toHexString(res))
        @Assert(toHexString(res), "f240a802041b5faf894502d43249e080d5d3f7e2d451f2cfc93b237cb5d2ee6f29ed4171143ea7896dcdb935ef29bcc4b8631d9670a381348926145d94b22ebb")
    }

    @TestCase
    public func test5(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.blake2s256, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "909052ce75dc79b301b0347ac904bae3b3117ce5abf963f16ee4c8ce08a3d407")
    }

    @TestCase
    public func test6(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.sha1, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "6adfb183a4a2c94a2f92dab5ade762a47889a5a1")
    }

    @TestCase
    public func test7(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.sha224, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "b033d770602994efa135c5248af300d81567ad5b59cec4bccbf15bcc")
    }
    @TestCase
    public func test8(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.sha256, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "936a185caaa266bb9cbe981e9e05cb78cd732b0b3280eb944412bb6f8f8f07af")
    }
    @TestCase
    public func test9(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.sha384, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "97982a5b1414b9078103a1c008c4e3526c27b41cdbcf80790560a40f2a9bf2ed4427ab1428789915ed4b3dc07c454bd9")
    }
    @TestCase
    public func test10(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.sha512, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "1594244d52f2d8c12b142bb61f47bc2eaf503d6d9ca8480cae9fcf112f66e4967dc5e8fa98285e36db8af1b8ffa8b84cb15e0fbcf836c3deb803c13f37659a60")
    }
    @TestCase
    public func test11(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.sha512_224, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "f66507e2077a88702bd3890f0e081184fba63530f0300b9fea50691a")
    }
    @TestCase
    public func test12(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.sha512_256, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "a716e87c54064789b75127f426e9fb7086d78a3026e7e02efcce6126a37505ae")
    }
    @TestCase
    public func test13(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.sha3_224, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "c4797897c58a0640df9c4e9a8f30570364d9ed8450c78ed155278ac0")
    }
    @TestCase
    public func test14(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.sha3_256, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "92dad9443e4dd6d70a7f11872101ebff87e21798e4fbb26fa4bf590eb440e71b")
    }
    @TestCase
    public func test15(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.sha3_384, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "dc6104dc2caff3ce2ccecbc927463fc3241c8531901449f1b1f4787394c9b3aa55a9e201d0bb0b1b7d7f8892bc127216")
    }
    @TestCase
    public func test16(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.sha3_512, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "938315ec7b0e0bcac648ae6f732f67e00f9c6caa3991627953434a0769b0bbb15474a429177013ed8a7e48990887d1e19533687ed2183fd2b6054c2e8828ca1c")
    }
    @TestCase
    public func test17(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.shake128, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "c10fb3319e7b048b84ed8ead46abbb9f")
    }
    @TestCase
    public func test18(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.shake256, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "0599df850188c1933b38dc74b7e6972bc054234f01cd7f9e8e2e8cc40acb149d")
    }
    @TestCase
    public func test19(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.mdc2, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "4e708ab6d197246eba3cf77d45ceee84")
    }
    @TestCase
    public func test20(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.ripemd160, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "8a73c5438c28e79e696144fa869886f240cfaddb")
    }
    @TestCase
    public func test21(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.whirlpool, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "807fb49ba72ce04205dc9bbfbc3481f189f8b1730571b6f588001ec4f37b97e12bc8cefd03598dace3c1118221bf3af78a8f5958c0f59c848af9bc8a6034ea7e")
    }
    @TestCase
    public func test22(): Unit {
        var str: Array<UInt8> = "helloworld".toUtf8Array()
        let res: Array<UInt8> = Digest.digest(DigestType.sm3, str)
        // println(toHexString(res))
        @Assert(toHexString(res), "c70c5f73da4e8b8b73478af54241469566f6497e16c053a03a0170fa00078283")
    }
}