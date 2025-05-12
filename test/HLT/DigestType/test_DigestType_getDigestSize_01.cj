//3rd_party_lib:crypto-ffi/build/crypto_ffi
//3rd_party_lib_ohos:crypto_ffi/build/aarch64-linux-ohos/crypto_ffi
import crypto_ffi.digestcj.*
import stdx.encoding.hex.*
@Test
public class TestDigestType{
    /***
        public func getDigestSize(): Int32
        测试场景:各对应准确
    ***/
    @TestCase
    public func testDigestTypeGetDigestSize01():Unit{
        @Assert(DigestType.mdNull.getDigestSize(),Int32(0))
        @Assert(DigestType.md4.getDigestSize(),Int32(16))
        @Assert(DigestType.md5.getDigestSize(),Int32(16))
        @Assert(DigestType.md5_sha1.getDigestSize(),Int32(36))
        @Assert(DigestType.blake2b512.getDigestSize(),Int32(64))
        @Assert(DigestType.blake2s256.getDigestSize(),Int32(32))
        @Assert(DigestType.sha1.getDigestSize(),Int32(20))
        @Assert(DigestType.sha224.getDigestSize(),Int32(28))
        @Assert(DigestType.sha256.getDigestSize(),Int32(32))
        @Assert(DigestType.sha384.getDigestSize(),Int32(48))
        @Assert(DigestType.sha512.getDigestSize(),Int32(64))
        @Assert(DigestType.sha512_224.getDigestSize(),Int32(28))
        @Assert(DigestType.sha512_256.getDigestSize(),Int32(32))
        @Assert(DigestType.sha3_224.getDigestSize(),Int32(28))
        @Assert(DigestType.sha3_256.getDigestSize(),Int32(32))
        @Assert(DigestType.sha3_384.getDigestSize(),Int32(48))
        @Assert(DigestType.sha3_512.getDigestSize(),Int32(64))
        @Assert(DigestType.shake128.getDigestSize(),Int32(16))
        @Assert(DigestType.shake256.getDigestSize(),Int32(32))
        @Assert(DigestType.mdc2.getDigestSize(),Int32(16))
        @Assert(DigestType.ripemd160.getDigestSize(),Int32(20))
        @Assert(DigestType.whirlpool.getDigestSize(),Int32(64))
        @Assert(DigestType.sm3.getDigestSize(),Int32(32))
    }
}