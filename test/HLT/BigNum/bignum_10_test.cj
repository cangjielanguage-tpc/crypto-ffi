//3rd_party_lib:crypto-ffi/build/crypto_ffi

import std.unittest.*
import std.unittest.testmacro.*
import crypto_ffi.bignumcj.*
import std.collection.*

/**
 * 验证 字符转换相关操作
 * public func bnBn2bin(a: CPointer<BIGNUM>): (String, Int32) 将 |a| 转化为二进制返回,并返回它的长度
 * public func bnBin2bin(s: String, len: Int32, ret: CPointer<BIGNUM>): Unit 将 s 中前 len 位的正整数转化为大数存在 ret
 * public func bnBn2hex(a: CPointer<BIGNUM>): String 将大数转化为十六进制的字符串返回
 * public func bnHex2bn(a: CPointer<BIGNUM>, str: String): Unit 将十六进制字符串转换为大数
 * public func bnDec2bn(a: CPointer<BIGNUM>, str: String): Unit 将十进制字符串转换为大数
 * public func bnBn2dec(a: CPointer<BIGNUM>): String 从大数提取 10 进制字符串
 *
 **/
@Test
public class BigNumTestJ {
    var flag = false
    // 验证: func bnBn2bin(a: CPointer<BIGNUM>): (String, Int32) 将 |a| 转化为二进制返回,并返回它的长度
    // 1.a为空   2.a为0   3.a为123456
    @TestCase
    public func bignum_test_039():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var (string_01_a, length_01_a) = bnBn2bin(nullNum_01_a)
        @Expect(string_01_a, "")
        @Expect(length_01_a, 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        var (string_02_a, length_02_a) = bnBn2bin(nullNum_02_a)
        @Expect(string_02_a, "")
        @Expect(length_02_a, 0)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 126) // ASCLL数量为0-127, 共128个
        var (string_03_a, length_03_a) = bnBn2bin(nullNum_03_a)
        @Expect(string_03_a, "~")
        @Expect(length_03_a, 1)
    }

    // 验证: func bnBin2bin(s: String, len: Int32, ret: CPointer<BIGNUM>): Unit 将 s 中前 len 位的正整数转化为大数存在 ret
    // 1.s为""   2.s为非数字   3.s为"123456789",len为0  4.s为"1",len为5  5.s为"123456789",len为5
    // 6.s为"123456789",len为-5  7.s为"000000000",len为5
    @TestCase
    public func bignum_test_040():Unit{ 
        var nullNum_ret: CPointer<BIGNUM> = bnNew()
        bnBin2bin("", 0, nullNum_ret)
        @Expect(bnGetWord(nullNum_ret), 0)

        nullNum_ret = bnNew()
        bnBin2bin("qwer", 3, nullNum_ret) // 转换的也是ASCLL码, 如q对应的ASCLL码113 十六进制是71, 前三位十六进制是71 77 65
        @Expect(bnGetWord(nullNum_ret), 7436133)

        nullNum_ret = bnNew()
        bnBin2bin("123456789", 0, nullNum_ret)
        @Expect(bnGetWord(nullNum_ret), 0)
        
        // nullNum_ret = bnNew()
        // bnBin2bin("1", 5, nullNum_ret) // 对应16进制 31 00 00 00 00
        // @Expect(bnGetWord(nullNum_ret), 210453397504)

        nullNum_ret= bnNew()
        bnBin2bin("123456789", 5, nullNum_ret)
        @Expect(bnGetWord(nullNum_ret), 211295614005)

        nullNum_ret = bnNew()
        bnBin2bin("123456789", -5, nullNum_ret)
        @Expect(bnGetWord(nullNum_ret), 0)

        nullNum_ret = bnNew()
        bnBin2bin("    ", 2, nullNum_ret)
        @Expect(bnGetWord(nullNum_ret), 8224)

        nullNum_ret = bnNew()
        bnBin2bin("000000000", 5, nullNum_ret)
        @Expect(bnGetWord(nullNum_ret), 206966894640)
    }

    // 验证: func bnBn2hex(a: CPointer<BIGNUM>): String 将大数转化为十六进制的字符串返回
    // 1.空的大数   2.a为0   3.a为1  4.a为123456789123456789
    @TestCase
    public func bignum_test_041():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var string_01_a = bnBn2hex(nullNum_01_a)
        @Expect(string_01_a, "0")

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        var string_02_a = bnBn2hex(nullNum_02_a)
        @Expect(string_02_a, "0")

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 1)
        var string_03_a = bnBn2hex(nullNum_03_a)
        @Expect(string_03_a, "01")

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 123456789123456789)
        var string_04_a = bnBn2hex(nullNum_04_a)
        @Expect(string_04_a, "01B69B4BACD05F15")
    }

    // 验证: func bnHex2bn(a: CPointer<BIGNUM>, str: String): Unit 将十六进制字符串转换为大数
    // 1.s为""   2.s为非数字   3.s为"123456789",非十六进制数字  4.s为"0x00000000"  5.s为"0xAABBCCDD"  6.s为"0x123ABC",位数不满的情况
    @TestCase
    public func bignum_test_042():Unit{
        var nullNum_a: CPointer<BIGNUM> = bnNew()
        try {
            bnHex2bn(nullNum_a, "")
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        bnHex2bn(nullNum_a, "aaaa")
        @Expect(bnGetWord(nullNum_a), 43690)

        bnHex2bn(nullNum_a, "123456789")
        @Expect(bnGetWord(nullNum_a), 4886718345)

        bnHex2bn(nullNum_a, "00000000")
        @Expect(bnGetWord(nullNum_a), 0)

        bnHex2bn(nullNum_a, "AABBCCDD")
        @Expect(bnGetWord(nullNum_a), 2864434397)

        bnHex2bn(nullNum_a, "123ABC")
        @Expect(bnGetWord(nullNum_a), 1194684)
    }

    // 验证: func bnDec2bn(a: CPointer<BIGNUM>, str: String): Unit 将十进制字符串转换为大数
    // 1.s为""   2.s为非数字   3.s为"0xAABBCCDD",非十进制  4.s为"123456789"  5.s为123456789123456789
    @TestCase
    public func bignum_test_043():Unit{
        var nullNum_a: CPointer<BIGNUM> = bnNew()
        try {
            bnDec2bn(nullNum_a, "")
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            bnDec2bn(nullNum_a, "aaaa")
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
        
        bnDec2bn(nullNum_a, "123456789")
        @Expect(bnGetWord(nullNum_a), 123456789)

        bnDec2bn(nullNum_a, "123456789123456789")
        @Expect(bnGetWord(nullNum_a), 123456789123456789)

        try {
            bnDec2bn(nullNum_a, "AABBCCDD")
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // 验证: func bnBn2dec(a: CPointer<BIGNUM>): String 从大数提取 10 进制字符串
    // 1.空的大数   2.a为0   3.a为1  4.a为123456789123456789 5.a为"0xAABBCCDD" 6.a为"0x00000000"
    @TestCase
    public func bignum_test_044():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var string_01_a = bnBn2dec(nullNum_01_a)
        @Expect(string_01_a, "0")

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        var string_02_a = bnBn2dec(nullNum_02_a)
        @Expect(string_02_a, "0")

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 1)
        var string_03_a = bnBn2dec(nullNum_03_a)
        @Expect(string_03_a, "1")

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 123456789123456789)
        var string_04_a = bnBn2dec(nullNum_04_a)
        @Expect(string_04_a, "123456789123456789")

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        bnHex2bn(nullNum_05_a, "AABBCCDD")
        var string_05_a = bnBn2dec(nullNum_05_a)
        @Expect(string_05_a, "2864434397")

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        bnHex2bn(nullNum_06_a, "00000000")
        var string_06_a = bnBn2dec(nullNum_06_a)
        @Expect(string_06_a, "0")
    }
}