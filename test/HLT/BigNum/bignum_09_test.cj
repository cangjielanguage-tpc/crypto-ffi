//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import bignumcj.*
from std import collection.*
from crypto4cj import utils.*

/**
 * 验证 随机数
 * public func bnRand(rnd: CPointer<BIGNUM>, bits: Int32, top: Int32, bottom: Int32): Unit 生成指定位的强随机大数
 * public func bnRandRange(rnd: CPointer<BIGNUM>, range: CPointer<BIGNUM>): Unit 生成0 ~ range范围的大数
 * public func bnPseudoRand(rnd: CPointer<BIGNUM>, bits: Int32, top: Int32, bottom: Int32): Unit 产生一个伪随机数
 * public func bnPseudoRandRange(rnd: CPointer<BIGNUM>, range: CPointer<BIGNUM>): Unit 生成0 ~ range范围的大数
 **/
@Test
public class BigNumTestI {
    // 若top=-1,最高位为0,top=0,最高位为1,top=1,最高位和次高位为1,bottom为真,随机数为偶数

    // 1.bits为0,top为-1,bottom为0    bits为0,top为-1,bottom为1    bits为0,top为0,bottom为0
    // bits为0,top为0,bottom为1    bits为0,top为1,bottom为0    bits为0,top为1,bottom为1
    // 2.bits为1,top为-1,bottom为0   bits为1,top为-1,bottom为1   bits为1,top为0,bottom为0
    // bits为1,top为0,bottom为1   bits为1,top为1,bottom为0    bits为1,top为1,bottom为1
    // 3.bits为-5,top为-1,bottom为0   bits为-5,top为-1,bottom为1   bits为-5,top为0,bottom为0
    // bits为-5,top为0,bottom为1   bits为-5,top为1,bottom为0   bits为-5,top为1,bottom为1
    // 4.bits为9,top为-1,bottom为0   bits为9,top为-1,bottom为1   bits为9,top为0,bottom为0
    // bits为9,top为0,bottom为1   bits为9,top为1,bottom为0   bits为9,top为1,bottom为1 
    // 验证: func bnRand(rnd: CPointer<BIGNUM>, bits: Int32, top: Int32, bottom: Int32): Unit 生成指定位的强随机大数
    @TestCase
    public func bignum_test_035():Unit{
        var (flag_01, nullNum_01) = randTest(0, -1, 0)
        @Expect(flag_01)
        println("随机数 nullNum_01 =  ${bnGetWord(nullNum_01)}")
        var (flag_02, nullNum_02) = randTest(0, -1, 1)
        @Expect(flag_02)
        println("随机数 nullNum_02 =  ${bnGetWord(nullNum_02)}")
        var (flag_03, nullNum_03) = randTest(0, 0, 0)
        @Expect(flag_03)
        println("随机数 nullNum_03 =  ${bnGetWord(nullNum_03)}")
        var (flag_04, nullNum_04) = randTest(0, 0, 1)
        @Expect(flag_04)
        println("随机数 nullNum_04 =  ${bnGetWord(nullNum_04)}")
        var (flag_05, nullNum_05) = randTest(0, 1, 0)
        @Expect(flag_05)
        println("随机数 nullNum_05 =  ${bnGetWord(nullNum_05)}")
        var (flag_06, nullNum_06) = randTest(0, 1, 1)
        @Expect(flag_06)
        println("随机数 nullNum_06 =  ${bnGetWord(nullNum_06)}")

        var (flag_07, nullNum_07) = randTest(1, -1, 0)
        @Expect(flag_07)
        println("随机数 nullNum_07 =  ${bnGetWord(nullNum_07)}")
        var (flag_08, nullNum_08) = randTest(1, -1, 1)
        @Expect(flag_08)
        println("随机数 nullNum_08 =  ${bnGetWord(nullNum_08)}")
        var (flag_09, nullNum_09) = randTest(1, 0, 0)
        @Expect(flag_09)
        println("随机数 nullNum_09 =  ${bnGetWord(nullNum_09)}")
        println(bnNumBits(nullNum_09))
        var (flag_10, nullNum_10) = randTest(1, 0, 1)
        @Expect(flag_10)
        println("随机数 nullNum_10 =  ${bnGetWord(nullNum_10)}")
        println(bnNumBits(nullNum_10))
        var (flag_11, nullNum_11) = randTest(1, 1, 0)
        @Expect(flag_11, false)
        println("随机数 nullNum_11 =  无法满足1bit 两个高位为1 的要求")
        println(bnNumBits(nullNum_11))
        var (flag_12, nullNum_12) = randTest(1, 1, 1)
        @Expect(flag_12, false)
        println("随机数 nullNum_12 =  无法满足1bit 两个高位为1 的要求")
        println(bnNumBits(nullNum_12))

        var (flag_13, nullNum_13) = randTest(-5, -1, 0)
        @Expect(flag_13, false)
        println("随机数 nullNum_13 =  长度为负数")
        println(bnNumBits(nullNum_13))
        var (flag_14, nullNum_14) = randTest(-5, -1, 1)
        @Expect(flag_14, false)
        println("随机数 nullNum_14 =  长度为负数")
        println(bnNumBits(nullNum_14))
        var (flag_15, nullNum_15) = randTest(-5, 0, 0)
        @Expect(flag_15, false)
        println("随机数 nullNum_15 =  长度为负数")
        println(bnNumBits(nullNum_15))
        var (flag_16, nullNum_16) = randTest(-5, 0, 1)
        @Expect(flag_16, false)
        println("随机数 nullNum_16 =  长度为负数")
        println(bnNumBits(nullNum_16))
        var (flag_17, nullNum_17) = randTest(-5, 1, 0)
        @Expect(flag_17, false)
        println("随机数 nullNum_17 =  长度为负数")
        println(bnNumBits(nullNum_17))
        var (flag_18, nullNum_18) = randTest(-5, 1, 1)
        @Expect(flag_18, false)
        println("随机数 nullNum_18 = 长度为负数")
        println(bnNumBits(nullNum_18))

        var (flag_19, nullNum_19) = randTest(9, -1, 0)
        @Expect(flag_19)
        println("随机数 nullNum_19 =  ${bnGetWord(nullNum_19)} - 奇数")
        var (flag_20, nullNum_20) = randTest(9, -1, 1)
        @Expect(flag_20)
        println("随机数 nullNum_20 =  ${bnGetWord(nullNum_20)} - 偶数")
        var (flag_21, nullNum_21) = randTest(9, 0, 0)
        @Expect(flag_21)
        println("随机数 nullNum_21 =  ${bnGetWord(nullNum_21)} - 奇数")
        var (flag_22, nullNum_22) = randTest(9, 0, 1)
        @Expect(flag_22)
        println("随机数 nullNum_22 =  ${bnGetWord(nullNum_22)} - 偶数")
        var (flag_23, nullNum_23) = randTest(9, 1, 0)
        @Expect(flag_23)
        println("随机数 nullNum_23 =  ${bnGetWord(nullNum_23)} - 奇数")
        var (flag_24, nullNum_24) = randTest(9, 1, 1)
        @Expect(flag_24)
        println("随机数 nullNum_24 =  ${bnGetWord(nullNum_24)} - 偶数")
    }

    // 验证: func bnPseudoRand(rnd: CPointer<BIGNUM>, bits: Int32, top: Int32, bottom: Int32): Unit 产生一个伪随机数
    @TestCase
    public func bignum_test_036():Unit{
        var (flag_01, nullNum_01) = pseudoRandTest(0, -1, 0)
        @Expect(flag_01)
        println("随机数 nullNum_01 =  ${bnGetWord(nullNum_01)}")
        var (flag_02, nullNum_02) = pseudoRandTest(0, -1, 1)
        @Expect(flag_02)
        println("随机数 nullNum_02 =  ${bnGetWord(nullNum_02)}")
        var (flag_03, nullNum_03) = pseudoRandTest(0, 0, 0)
        @Expect(flag_03)
        println("随机数 nullNum_03 =  ${bnGetWord(nullNum_03)}")
        var (flag_04, nullNum_04) = pseudoRandTest(0, 0, 1)
        @Expect(flag_04)
        println("随机数 nullNum_04 =  ${bnGetWord(nullNum_04)}")
        var (flag_05, nullNum_05) = pseudoRandTest(0, 1, 0)
        @Expect(flag_05)
        println("随机数 nullNum_05 =  ${bnGetWord(nullNum_05)}")
        var (flag_06, nullNum_06) = pseudoRandTest(0, 1, 1)
        @Expect(flag_06)
        println("随机数 nullNum_06 =  ${bnGetWord(nullNum_06)}")

        var (flag_07, nullNum_07) = pseudoRandTest(1, -1, 0)
        @Expect(flag_07)
        println("随机数 nullNum_07 =  ${bnGetWord(nullNum_07)}")
        var (flag_08, nullNum_08) = pseudoRandTest(1, -1, 1)
        @Expect(flag_08)
        println("随机数 nullNum_08 =  ${bnGetWord(nullNum_08)}")
        var (flag_09, nullNum_09) = pseudoRandTest(1, 0, 0)
        @Expect(flag_09)
        println("随机数 nullNum_09 =  ${bnGetWord(nullNum_09)}")
        var (flag_10, nullNum_10) = pseudoRandTest(1, 0, 1)
        @Expect(flag_10)
        println("随机数 nullNum_10 =  ${bnGetWord(nullNum_10)}")
        var (flag_11, nullNum_11) = pseudoRandTest(1, 1, 0)
        @Expect(flag_11, false)
        println("随机数 nullNum_11 =  无法满足1bit 两个高位为1 的要求")
        println(bnNumBits(nullNum_11))
        var (flag_12, nullNum_12) = pseudoRandTest(1, 1, 1)
        @Expect(flag_12, false)
        println("随机数 nullNum_12 =  无法满足1bit 两个高位为1 的要求")
        println(bnNumBits(nullNum_12))

        var (flag_13, nullNum_13) = pseudoRandTest(-5, -1, 0)
        @Expect(flag_13, false)
        println("随机数 nullNum_13 =  长度为负数")
        println(bnNumBits(nullNum_13))
        var (flag_14, nullNum_14) = pseudoRandTest(-5, -1, 1)
        @Expect(flag_14, false)
        println("随机数 nullNum_14 =  长度为负数")
        println(bnNumBits(nullNum_14))
        var (flag_15, nullNum_15) = pseudoRandTest(-5, 0, 0)
        @Expect(flag_15, false)
        println("随机数 nullNum_15 =  长度为负数")
        println(bnNumBits(nullNum_15))
        var (flag_16, nullNum_16) = pseudoRandTest(-5, 0, 1)
        @Expect(flag_16, false)
        println("随机数 nullNum_16 =  长度为负数")
        println(bnNumBits(nullNum_16))
        var (flag_17, nullNum_17) = pseudoRandTest(-5, 1, 0)
        @Expect(flag_17, false)
        println("随机数 nullNum_17 =  长度为负数")
        println(bnNumBits(nullNum_17))
        var (flag_18, nullNum_18) = pseudoRandTest(-5, 1, 1)
        @Expect(flag_18, false)
        println("随机数 nullNum_18 = 长度为负数")
        println(bnNumBits(nullNum_18))

        var (flag_19, nullNum_19) = pseudoRandTest(9, -1, 0)
        @Expect(flag_19)
        println("随机数 nullNum_19 =  ${bnGetWord(nullNum_19)} - 奇数")
        var (flag_20, nullNum_20) = pseudoRandTest(9, -1, 1)
        @Expect(flag_20)
        println("随机数 nullNum_20 =  ${bnGetWord(nullNum_20)} - 偶数")
        var (flag_21, nullNum_21) = pseudoRandTest(9, 0, 0)
        @Expect(flag_21)
        println("随机数 nullNum_21 =  ${bnGetWord(nullNum_21)} - 奇数")
        var (flag_22, nullNum_22) = pseudoRandTest(9, 0, 1)
        @Expect(flag_22)
        println("随机数 nullNum_22 =  ${bnGetWord(nullNum_22)} - 偶数")
        var (flag_23, nullNum_23) = pseudoRandTest(9, 1, 0)
        @Expect(flag_23)
        println("随机数 nullNum_23 =  ${bnGetWord(nullNum_23)} - 奇数")
        var (flag_24, nullNum_24) = pseudoRandTest(9, 1, 1)
        @Expect(flag_24)
        println("随机数 nullNum_24 =  ${bnGetWord(nullNum_24)} - 偶数")
    }

    // 验证: func bnRandRange(rnd: CPointer<BIGNUM>, range: CPointer<BIGNUM>): Unit 生成0 ~ range范围的大数
    // 1.range为空   2.range为0   3.range为1  4.range为2  5.range为12345 
    @TestCase
    public func bignum_test_037():Unit{
        var rnd_01: CPointer<BIGNUM> = bnNew()
        var range_01: CPointer<BIGNUM> = bnNew()
        bnRandRange(rnd_01, range_01)
        @Expect(bnGetWord(rnd_01), 0)
        println(bnGetWord(rnd_01))

        var rnd_02: CPointer<BIGNUM> = bnNew()
        var range_02: CPointer<BIGNUM> = bnNew()
        bnSetWord(range_02, 0)
        bnRandRange(rnd_02, range_02)
        @Expect(bnGetWord(rnd_02), 0)
        println(bnGetWord(rnd_02))

        var rnd_03: CPointer<BIGNUM> = bnNew()
        var range_03: CPointer<BIGNUM> = bnNew()
        bnSetWord(range_03, 1)
        bnRandRange(rnd_03, range_03)
        println(bnGetWord(rnd_03))

        var rnd_04: CPointer<BIGNUM> = bnNew()
        var range_04: CPointer<BIGNUM> = bnNew()
        bnSetWord(range_04, 2)
        bnRandRange(rnd_04, range_04)
        println(bnGetWord(rnd_04))

        var rnd_05: CPointer<BIGNUM> = bnNew()
        var range_05: CPointer<BIGNUM> = bnNew()
        bnSetWord(range_05, 12345)
        bnRandRange(rnd_05, range_05)
        println(bnGetWord(rnd_05))
    }

    // 验证: func bnPseudoRandRange(rnd: CPointer<BIGNUM>, range: CPointer<BIGNUM>): Unit 生成0 ~ range范围的大数
    // 1.range为空   2.range为0   3.range为1  4.range为2  5.range为12345 
    @TestCase
    public func bignum_test_038():Unit{
        var rnd_01: CPointer<BIGNUM> = bnNew()
        var range_01: CPointer<BIGNUM> = bnNew()
        bnPseudoRandRange(rnd_01, range_01)
        @Expect(bnGetWord(rnd_01), 0)
        println(bnGetWord(rnd_01))

        var rnd_02: CPointer<BIGNUM> = bnNew()
        var range_02: CPointer<BIGNUM> = bnNew()
        bnSetWord(range_02, 0)
        bnPseudoRandRange(rnd_02, range_02)
        @Expect(bnGetWord(rnd_02), 0)
        println(bnGetWord(rnd_02))

        var rnd_03: CPointer<BIGNUM> = bnNew()
        var range_03: CPointer<BIGNUM> = bnNew()
        bnSetWord(range_03, 1)
        bnPseudoRandRange(rnd_03, range_03)
        println(bnGetWord(rnd_03))

        var rnd_04: CPointer<BIGNUM> = bnNew()
        var range_04: CPointer<BIGNUM> = bnNew()
        bnSetWord(range_04, 2)
        bnPseudoRandRange(rnd_04, range_04)
        println(bnGetWord(rnd_04))

        var rnd_05: CPointer<BIGNUM> = bnNew()
        var range_05: CPointer<BIGNUM> = bnNew()
        bnSetWord(range_05, 12345)
        bnPseudoRandRange(rnd_05, range_05)
        println(bnGetWord(rnd_05)) 
    }

    func randTest(bits: Int32, top: Int32, bottom: Int32): (Bool, CPointer<BIGNUM>) {
        var nullNum: CPointer<BIGNUM> = bnNew()
        try {
            bnRand(nullNum, bits, top, bottom)
        }catch(e: CryptoException) {
            println(e)
            return (false, nullNum)
        }
        return (true, nullNum)
    }

    func pseudoRandTest(bits: Int32, top: Int32, bottom: Int32): (Bool, CPointer<BIGNUM>) {
        var nullNum: CPointer<BIGNUM> = bnNew()
        try {
            bnPseudoRand(nullNum, bits, top, bottom)
        }catch(e: CryptoException) {
            println(e)
            return (false, nullNum)
        }
        return (true, nullNum)
    }
}