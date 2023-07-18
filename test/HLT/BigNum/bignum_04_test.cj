//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import bignumcj.*
from std import collection.*

/**
 * 验证 大数与整数的计算
 * public func bnAddWord(a: CPointer<BIGNUM>, w: UInt64): Unit 大数 a 加上 w,值储存在 a 中,a = a + w
 * public func bnSubWord(a: CPointer<BIGNUM>, w: UInt64): Unit 大数 a 减去 w,值储存在 a 中,a = a - w
 * public func bnMulWord(a: CPointer<BIGNUM>, w: UInt64): Unit 大数 a 乘以 w,值储存在 a 中,a = a * w
 * public func bnDivWord(a: CPointer<BIGNUM>, w: UInt64): Unit 大数 a 除以 w,值储存在 a 中,返回余数 a = a / w;
 * public func bnModWord(a: CPointer<BIGNUM>, w: UInt64): UInt64 大数 a 模 w,返回余数
 *
 **/
@Test
public class BigNumTestD {
    var flag = false
    // 验证: func bnAddWord(a: CPointer<BIGNUM>, w: UInt64): Unit
    // 1.a为空,w为0  2.a为0,w为0  3.a为0,w为100  4.a为200,w为0  5.a为300,w为300
    @TestCase
    public func bignum_test_015():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        bnAddWord(nullNum_01_a, 0)
        @Expect(bnGetWord(nullNum_01_a), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        bnAddWord(nullNum_02_a, 0)
        @Expect(bnGetWord(nullNum_02_a), 0)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 0)
        bnAddWord(nullNum_03_a, 100)
        @Expect(bnGetWord(nullNum_03_a), 100)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 200)
        bnAddWord(nullNum_04_a, 0)
        @Expect(bnGetWord(nullNum_04_a), 200)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 300)
        bnAddWord(nullNum_05_a, 300)
        @Expect(bnGetWord(nullNum_05_a), 600)
    }

    // 验证: func bnSubWord(a: CPointer<BIGNUM>, w: UInt64): Unit
    // 1.a为空,w为0  2.a为0,w为0   3.a为0,w为100  4.a为200,w为0  5.a为200,w为300  6.a为300,w为300  7.a为500,w为400 
    @TestCase
    public func bignum_test_016():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        bnSubWord(nullNum_01_a, 0)
        @Expect(bnGetWord(nullNum_01_a), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        bnSubWord(nullNum_02_a, 0)
        @Expect(bnGetWord(nullNum_02_a), 0)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 0)
        bnSubWord(nullNum_03_a, 100)
        var rString_03 = bnBn2dec(nullNum_03_a)
        @Expect(rString_03, "-100")

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 200)
        bnSubWord(nullNum_04_a, 0)
        @Expect(bnGetWord(nullNum_04_a), 200)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 200)
        bnSubWord(nullNum_05_a, 300)
        var rString_05 = bnBn2dec(nullNum_05_a)
        @Expect(rString_05, "-100")

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 300)
        bnSubWord(nullNum_06_a, 300)
        @Expect(bnGetWord(nullNum_06_a), 0)

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 500)
        bnSubWord(nullNum_07_a, 400)
        @Expect(bnGetWord(nullNum_07_a), 100)
    }

    // 验证: func bnMulWord(a: CPointer<BIGNUM>, w: UInt64): Unit
    // 1.a为空,w为0  2.a为0,w为0   3.a为0,w为100  4.a为200,w为0  5.a为123456,w为789123 
    @TestCase
    public func bignum_test_017():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        bnMulWord(nullNum_01_a, 0)
        @Expect(bnGetWord(nullNum_01_a), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        bnMulWord(nullNum_02_a, 0)
        @Expect(bnGetWord(nullNum_02_a), 0)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 0)
        bnMulWord(nullNum_03_a, 100)
        @Expect(bnGetWord(nullNum_03_a), 0)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 200)
        bnMulWord(nullNum_04_a, 0)
        @Expect(bnGetWord(nullNum_04_a), 0)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 123456)
        bnMulWord(nullNum_05_a, 789123)
        @Expect(bnGetWord(nullNum_05_a), 97421969088)
    }

    // 验证: func bnDivWord(a: CPointer<BIGNUM>, w: UInt64): Unit
    // 1.a为空,w为0  2.a为0,w为0   3.a为100,w为0  4.a为0,w为200  5.a为7891234, w为123456  6.a为2356,w为875421 7.a为9876,w为9876
    @TestCase
    public func bignum_test_018():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        try {
            bnDivWord(nullNum_01_a, 0)
            @Expect(bnGetWord(nullNum_01_a), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        try {
            bnDivWord(nullNum_02_a, 0)
            @Expect(bnGetWord(nullNum_02_a), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 100)
        try {
            bnDivWord(nullNum_03_a, 0)
            @Expect(bnGetWord(nullNum_03_a), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
        
        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 0)
        bnDivWord(nullNum_04_a, 200)
        @Expect(bnGetWord(nullNum_04_a), 0)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 7891234)
        bnDivWord(nullNum_05_a, 123456)
        @Expect(bnGetWord(nullNum_05_a), 63)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 2356)
        bnDivWord(nullNum_06_a, 875421)
        @Expect(bnGetWord(nullNum_06_a), 0)

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 9876)
        bnDivWord(nullNum_07_a, 9876)
        @Expect(bnGetWord(nullNum_07_a), 1)
    }

    // 验证: func bnModWord(a: CPointer<BIGNUM>, w: UInt64): UInt64
    // 1.a为空,w为0  2.a为0,w为0   3.a为100,w为0  4.a为0,w为200  5.a为7891234, w为123456  6.a为2356,w为875421 7.a为9876,w为9876
    @TestCase
    public func bignum_test_019():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        try {
            var result_01_a = bnModWord(nullNum_01_a, 0)
            @Expect(result_01_a, 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        try {
            var result_02_a = bnModWord(nullNum_02_a, 0)
            @Expect(result_02_a, 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 100)
        try {
            var result_03_a = bnModWord(nullNum_03_a, 0)
            @Expect(result_03_a, 100)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 0)
        var result_04_a = bnModWord(nullNum_04_a, 200)
        @Expect(result_04_a, 0)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 7891234)
        var result_05_a = bnModWord(nullNum_05_a, 123456)
        @Expect(result_05_a, 113506)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 2356)
        var result_06_a = bnModWord(nullNum_06_a, 875421)
        @Expect(result_06_a, 2356)

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 9876)
        var result_07_a = bnModWord(nullNum_07_a, 9876)
        @Expect(result_07_a, 0)
    }
}