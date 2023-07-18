//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import bignumcj.*
from std import collection.*

/**
 * 验证 上下文 和 两个大数的基础计算1
 * public func bnCtxNew(): CPointer<BN_CTX> 申请一个新的上下文结构
 * public func bnCtxFree(c: CPointer<BN_CTX>): Unit 释放上下文结构
 * public func bnAdd(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit 对大数执行整数加法操作
 * public func bnSub(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit 计算a与b的差,值储存在r中, r = a - b
 * public func bnMul(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a与b的积,值储存在r中 r = a * b;
 **/
@Test
public class BigNumTestE {
    // 验证: func bnCtxNew(): CPointer<BN_CTX>
    // 创建-释放-释放
    @TestCase
    public func bignum_test_020():Unit{
        var context: CPointer<BN_CTX> = bnCtxNew()
        bnCtxFree(context) // 不能连续释放
        //bnCtxFree(context) 
    }

    // 验证: func bnCtxFree(c: CPointer<BN_CTX>): Unit
    // 创建-创建-释放-创建-释放
    @TestCase
    public func bignum_test_021():Unit{
        var context: CPointer<BN_CTX> = bnCtxNew()
        context = bnCtxNew()
        bnCtxFree(context)
        context = bnCtxNew()
        bnCtxFree(context)
    }

    // 验证: func bnAdd(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit
    // 1.两个空的大数   2.a为空,b为100   3.a为200,b为空  4.a为0,b为0  5.a为200,b为0  6.a为0,b为300  7.a为123,b为4567  8.
    @TestCase
    public func bignum_test_022():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_b: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        bnAdd(nullNum_01_r, nullNum_01_a, nullNum_01_b)
        @Expect(bnGetWord(nullNum_01_r), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_b: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_b, 100)
        bnAdd(nullNum_02_r, nullNum_02_a, nullNum_02_b)
        @Expect(bnGetWord(nullNum_02_r), 100)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_b: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 200)
        bnAdd(nullNum_03_r, nullNum_03_a, nullNum_03_b)
        @Expect(bnGetWord(nullNum_03_r), 200)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_b: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 0)
        bnSetWord(nullNum_04_b, 0)
        bnSetWord(nullNum_04_r, 111)
        bnAdd(nullNum_04_r, nullNum_04_a, nullNum_04_b)
        @Expect(bnGetWord(nullNum_04_r), 0)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_b: CPointer<BIGNUM> = bnNew()
        var nullNum_05_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 200)
        bnSetWord(nullNum_05_b, 0)
        bnAdd(nullNum_05_r, nullNum_05_a, nullNum_05_b)
        @Expect(bnGetWord(nullNum_05_r), 200)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        var nullNum_06_b: CPointer<BIGNUM> = bnNew()
        var nullNum_06_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 0)
        bnSetWord(nullNum_06_b, 300)
        bnSetWord(nullNum_06_r, 123456789)
        bnAdd(nullNum_06_r, nullNum_06_a, nullNum_06_b)
        @Expect(bnGetWord(nullNum_06_r), 300)

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        var nullNum_07_b: CPointer<BIGNUM> = bnNew()
        var nullNum_07_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 123)
        bnSetWord(nullNum_07_b, 4567)
        bnAdd(nullNum_07_r, nullNum_07_a, nullNum_07_b)
        @Expect(bnGetWord(nullNum_07_r), 4690)
    }

    // 验证: func bnSub(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit
    // 1.两个空的大数   2.a为空,b为100   3.a为200,b为空  4.a为0,b为0  5.a为200,b为0  6.a为0,b为300  7.a为123,b为4567  8.a为123987,b为4567 
    @TestCase
    public func bignum_test_023():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_b: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        bnSub(nullNum_01_r, nullNum_01_a, nullNum_01_b)
        @Expect(bnGetWord(nullNum_01_r), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_b: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_b, 100)
        bnSub(nullNum_02_r, nullNum_02_a, nullNum_02_b)
        var rString_02 = bnBn2dec(nullNum_02_r)
        @Expect(rString_02, "-100")

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_b: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 200)
        bnSub(nullNum_03_r, nullNum_03_a, nullNum_03_b)
        @Expect(bnGetWord(nullNum_03_r), 200)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_b: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 0)
        bnSetWord(nullNum_04_b, 0)
        bnSetWord(nullNum_04_r, 111)
        bnSub(nullNum_04_r, nullNum_04_a, nullNum_04_b)
        @Expect(bnGetWord(nullNum_04_r), 0)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_b: CPointer<BIGNUM> = bnNew()
        var nullNum_05_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 200)
        bnSetWord(nullNum_05_b, 0)
        bnSub(nullNum_05_r, nullNum_05_a, nullNum_05_b)
        @Expect(bnGetWord(nullNum_05_r), 200)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        var nullNum_06_b: CPointer<BIGNUM> = bnNew()
        var nullNum_06_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 0)
        bnSetWord(nullNum_06_b, 300)
        bnSetWord(nullNum_06_r, 123456789)
        bnSub(nullNum_06_r, nullNum_06_a, nullNum_06_b)
        var rString_06 = bnBn2dec(nullNum_06_r)
        @Expect(rString_06, "-300")

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        var nullNum_07_b: CPointer<BIGNUM> = bnNew()
        var nullNum_07_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 123)
        bnSetWord(nullNum_07_b, 4567)
        bnSub(nullNum_07_r, nullNum_07_a, nullNum_07_b)
        var rString_07 = bnBn2dec(nullNum_07_r)
        @Expect(rString_07, "-4444")

        var nullNum_08_a: CPointer<BIGNUM> = bnNew()
        var nullNum_08_b: CPointer<BIGNUM> = bnNew()
        var nullNum_08_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_08_a, 123987)
        bnSetWord(nullNum_08_b, 4567)
        bnSub(nullNum_08_r, nullNum_08_a, nullNum_08_b)
        @Expect(bnGetWord(nullNum_08_r), 119420)
    }

    // 验证: func bnMul(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit
    // 1.两个空的大数   2.a为空,b为100   3.a为200,b为空  4.a为0,b为0  5.a为200,b为0  6.a为0,b为300  7.a为1,b为4567  8.a为123,b为1  9.a为123,b为4567 
    @TestCase
    public func bignum_test_024():Unit{
        var context: CPointer<BN_CTX> = bnCtxNew()
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_b: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        bnMul(nullNum_01_r, nullNum_01_a, nullNum_01_b, context)
        @Expect(bnGetWord(nullNum_01_r), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_b: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_b, 100)
        bnMul(nullNum_02_r, nullNum_02_a, nullNum_02_b, context)
        @Expect(bnGetWord(nullNum_02_r), 0)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_b: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 200)
        bnMul(nullNum_03_r, nullNum_03_a, nullNum_03_b, context)
        @Expect(bnGetWord(nullNum_03_r), 0)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_b: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 0)
        bnSetWord(nullNum_04_b, 0)
        bnSetWord(nullNum_04_r, 111)
        bnMul(nullNum_04_r, nullNum_04_a, nullNum_04_b, context)
        @Expect(bnGetWord(nullNum_04_r), 0)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_b: CPointer<BIGNUM> = bnNew()
        var nullNum_05_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 200)
        bnSetWord(nullNum_05_b, 0)
        bnMul(nullNum_05_r, nullNum_05_a, nullNum_05_b, context)
        @Expect(bnGetWord(nullNum_05_r), 0)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        var nullNum_06_b: CPointer<BIGNUM> = bnNew()
        var nullNum_06_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 0)
        bnSetWord(nullNum_06_b, 300)
        bnSetWord(nullNum_06_r, 123456789)
        bnMul(nullNum_06_r, nullNum_06_a, nullNum_06_b, context)
        @Expect(bnGetWord(nullNum_06_r), 0)

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        var nullNum_07_b: CPointer<BIGNUM> = bnNew()
        var nullNum_07_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 1)
        bnSetWord(nullNum_07_b, 4567)
        bnMul(nullNum_07_r, nullNum_07_a, nullNum_07_b, context)
        @Expect(bnGetWord(nullNum_07_r), 4567)

        var nullNum_08_a: CPointer<BIGNUM> = bnNew()
        var nullNum_08_b: CPointer<BIGNUM> = bnNew()
        var nullNum_08_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_08_a, 123)
        bnSetWord(nullNum_08_b, 1)
        bnMul(nullNum_08_r, nullNum_08_a, nullNum_08_b, context)
        @Expect(bnGetWord(nullNum_08_r), 123)

        var nullNum_09_a: CPointer<BIGNUM> = bnNew()
        var nullNum_09_b: CPointer<BIGNUM> = bnNew()
        var nullNum_09_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_09_a, 123)
        bnSetWord(nullNum_09_b, 4567)
        bnMul(nullNum_09_r, nullNum_09_a, nullNum_09_b, context)
        @Expect(bnGetWord(nullNum_09_r), 561741)
    }
}