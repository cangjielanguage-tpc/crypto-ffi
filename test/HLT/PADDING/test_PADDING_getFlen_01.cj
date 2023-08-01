//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from encoding import hex.*
from crypto4cj import rsacj.*
@Test
public class TestPADDING01{
    /***
        public func getFlen(rsaSize: Int32): Int32
        测试场景:各枚举值准确
    ***/
    @TestCase
    public func testPADDINGGetFlen01():Unit{
        @Assert(PADDING.RSA_PKCS1_PADDING.getFlen(11),Int32(0))
        @Assert(PADDING.RSA_PKCS1_PADDING.getFlen(10),Int32(-1))
        @Assert(PADDING.RSA_NO_PADDING.getFlen(11),Int32(11))
        @Assert(PADDING.RSA_NO_PADDING.getFlen(-1),Int32(-1))
        @Assert(PADDING.RSA_PKCS1_OAEP_PADDING.getFlen(42),Int32(0))
        @Assert(PADDING.RSA_PKCS1_OAEP_PADDING.getFlen(41),Int32(-1))
        @Assert(PADDING.RSA_X931_PADDING.getFlen(2),Int32(0))
        @Assert(PADDING.RSA_X931_PADDING.getFlen(1),Int32(-1))
    }
}