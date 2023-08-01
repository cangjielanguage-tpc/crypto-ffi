//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from crypto4cj import digestcj.*
from encoding import hex.*
@Test
public class TestDigestType{
    /***
        public func getDigestTypeId(): Int32
        测试场景:各对应准确
    ***/
    @TestCase
    public func testDigestTypeGetDigestTypeId01():Unit{
        @Assert(DigestType.mdNull.getDigestTypeId(),Int32(0))
        @Assert(DigestType.md4.getDigestTypeId(),Int32(257))
        @Assert(DigestType.md5.getDigestTypeId(),Int32(4))
        @Assert(DigestType.md5_sha1.getDigestTypeId(),Int32(114))
        @Assert(DigestType.blake2b512.getDigestTypeId(),Int32(1056))
        @Assert(DigestType.blake2s256.getDigestTypeId(),Int32(1057))
        @Assert(DigestType.sha1.getDigestTypeId(),Int32(64))
        @Assert(DigestType.sha224.getDigestTypeId(),Int32(675))
        @Assert(DigestType.sha256.getDigestTypeId(),Int32(672))
        @Assert(DigestType.sha384.getDigestTypeId(),Int32(673))
        @Assert(DigestType.sha512.getDigestTypeId(),Int32(674))
        @Assert(DigestType.sha512_224.getDigestTypeId(),Int32(1094))
        @Assert(DigestType.sha512_256.getDigestTypeId(),Int32(1095))
        @Assert(DigestType.sha3_224.getDigestTypeId(),Int32(1096))
        @Assert(DigestType.sha3_256.getDigestTypeId(),Int32(1097))
        @Assert(DigestType.sha3_384.getDigestTypeId(),Int32(1098))
        @Assert(DigestType.sha3_512.getDigestTypeId(),Int32(1099))
        @Assert(DigestType.shake128.getDigestTypeId(),Int32(1100))
        @Assert(DigestType.shake256.getDigestTypeId(),Int32(1101))
        @Assert(DigestType.mdc2.getDigestTypeId(),Int32(95))
        @Assert(DigestType.ripemd160.getDigestTypeId(),Int32(117))
        @Assert(DigestType.whirlpool.getDigestTypeId(),Int32(804))
        @Assert(DigestType.sm3.getDigestTypeId(),Int32(1143))
    }
}