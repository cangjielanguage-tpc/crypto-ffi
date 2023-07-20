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
    let str1: Array<UInt8> = "helloworld".toUtf8Array()
    let str2: Array<UInt8> = "helloworld".toUtf8Array()

    @TestCase
    public func test1(): Unit {
        var digest: Digest = Digest(DigestType.md5)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "8be363cf63c20050aaad7dbe737acd73")
    }

    @TestCase
    public func test2(): Unit {
        var digest: Digest = Digest(DigestType.md4)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "602051ea5c64aa3c5c9bd5fe09d7d02e")
    }

    @TestCase
    public func test3(): Unit {
        var digest: Digest = Digest(DigestType.md5_sha1)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "8be363cf63c20050aaad7dbe737acd73d40de44dd7543f4ac8ae92298d8679832602acbc")
    }

    @TestCase
    public func test4(): Unit {
        var digest: Digest = Digest(DigestType.blake2b512)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "8bd0e1af5429f53fc5e3fd7b55a129f435b8e2b2a858d6f8d78e13b2dc965ac77ce720ea2909581400d0bfdb8ef791ed866a75f802959a06012247410d8aedef")
    }

    @TestCase
    public func test5(): Unit {
        var digest: Digest = Digest(DigestType.blake2s256)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "3bbdde142fb134c7662563d72475bd44fdd84521619cac42c8684a8da7a0e185")
    }

    @TestCase
    public func test6(): Unit {
        var digest: Digest = Digest(DigestType.sha1)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "d40de44dd7543f4ac8ae92298d8679832602acbc")
    }

    @TestCase
    public func test7(): Unit {
        var digest: Digest = Digest(DigestType.sha224)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "998d9063635acba20dc0d867a9e7d2e76ccd13d2e19c594301082fc8")
    }
    @TestCase
    public func test8(): Unit {
        var digest: Digest = Digest(DigestType.sha256)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "2daa479d8395215a7c9769f9f7a0e2f7e142385569e66cc7ded475429bda8147")
    }
    @TestCase
    public func test9(): Unit {
        var digest: Digest = Digest(DigestType.sha384)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "ef11dd0bc506aa7aa962dd158efbd4bb8468aefbdd234e96f264c407f457ff5be073d82e20b3e1be3bc0e55c435484d5")
    }
    @TestCase
    public func test10(): Unit {
        var digest: Digest = Digest(DigestType.sha512)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "e47f09f348e8edc4455118b0098a6cd800c6d224d66f0aab0b5672ac95607bdee95536c6db1e6839e1de1af049dbb517c27b17f0c15d102b1fe0340a4078d812")
    }
    @TestCase
    public func test11(): Unit {
        var digest: Digest = Digest(DigestType.sha512_224)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "b5edfcdc4de3f2269bbd437fc5532c48fcca9301a4816639cece2a1a")
    }
    @TestCase
    public func test12(): Unit {
        var digest: Digest = Digest(DigestType.sha512_256)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "7a7b23edddf9c5c7844c64f120893f91d02d72e34785bc73afdac84df85a0042")
    }
    @TestCase
    public func test13(): Unit {
        var digest: Digest = Digest(DigestType.sha3_224)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "432bafdefb69bff786a6c076e88012345f5080b149898c64e96491c9")
    }
    @TestCase
    public func test14(): Unit {
        var digest: Digest = Digest(DigestType.sha3_256)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "93e5965c2425ebdfaeb8061a34470fe40b6e6e7ad62bfe5765ce6dad3f7710d8")
    }
    @TestCase
    public func test15(): Unit {
        var digest: Digest = Digest(DigestType.sha3_384)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "3ae5eabea88727706d9152d28a2111537b3793be9fb7555853844c11d9246c41d9d7bfd7196a708011b384fd212edb80")
    }
    @TestCase
    public func test16(): Unit {
        var digest: Digest = Digest(DigestType.sha3_512)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "ba56bd5b1c0f7b32606be3fc4c4a89f718761826dc4abc39de670e03af0d4965e54ed92ac10e35fc23007089a466ccc931ab14077c80ed1601059c793ad9e80e")
    }
    @TestCase
    public func test17(): Unit {
        var digest: Digest = Digest(DigestType.shake128)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "8be8c675a4a18298b4b9b4ecd4fb40d5")
    }
    @TestCase
    public func test18(): Unit {
        var digest: Digest = Digest(DigestType.shake256)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "4ae4d01c834282aba57eb2ecdfb449d432e17cbf14ff23543ee7ad9c9630bb2c")
    }
    @TestCase
    public func test19(): Unit {
        var digest: Digest = Digest(DigestType.mdc2)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "4d7a0c9525a4381252961458e7ca8a81")
    }
    @TestCase
    public func test20(): Unit {
        var digest: Digest = Digest(DigestType.ripemd160)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "80325cdff817f63c09fcb8f889d33b64cee6ea49")
    }
    @TestCase
    public func test21(): Unit {
        var digest: Digest = Digest(DigestType.whirlpool)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "f37f7291eea9fb8c038a91d2bbcb77615d5b29a90bfce7cf7a839dfe33c33b02840f21c791b6ed05e50f4863bfeed2bb67ac45349f722ac3f15cedbdd9936426")
    }
    @TestCase
    public func test22(): Unit {
        var digest: Digest = Digest(DigestType.sm3)
        digest.update(str1)
        digest.update(str2)
        let res: Array<UInt8> = digest.final()
        // println(toHexString(res))
        @Assert(toHexString(res), "11f58b958948b2454e91725a5a69df3ff59c229559c3a99a73bb61f931870aa3")
    }
}