//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import bignumcj.*
from std import collection.*

/**
 * 验证 大数的复杂计算1
 * public func bnGcd(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a与b的最大公约数,值储存在r中, r = gcd(a,b)
 * public func bnSqr(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a的平方,值储存在r中,r = a * a
 * public func bnModSqr(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a的平方,再模m,值储存在r中, r = (a * a) % m
 * public func bnExp(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, p: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a的p次方,值储存在r中, r = a^p
 * public func bnModExp(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, p: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a的p次方,再模m,值储存在r中, r = (a ^ p) % m
 **/
@Test
public class BigNumTestG {
    var flag = false
    var context: CPointer<BN_CTX> = bnCtxNew()
    // 验证: func bnGcd(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a与b的最大公约数,值储存在r中, r = gcd(a,b)
    // 1.两个空的大数   2.a为空,b为100   3.a为200,b为空  4.a为0,b为0  5.a为200,b为0  6.a为0,b为300
    // 7.a为1,b为4567  8.a为123,b为1  9.a为123,b为123  10.a为13,b为17  11.a为1234,b为5678
    @TestCase
    public func bignum_test_027():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_b: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        bnGcd(nullNum_01_r, nullNum_01_a, nullNum_01_b, context)
        @Expect(bnGetWord(nullNum_01_r), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_b: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_b, 100)
        bnGcd(nullNum_02_r, nullNum_02_a, nullNum_02_b, context)
        @Expect(bnGetWord(nullNum_02_r), 100)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_b: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 200)
        bnGcd(nullNum_03_r, nullNum_03_a, nullNum_03_b, context)
        @Expect(bnGetWord(nullNum_03_r), 200)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_b: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 0)
        bnSetWord(nullNum_04_b, 0)
        bnSetWord(nullNum_04_r, 111)
        bnGcd(nullNum_04_r, nullNum_04_a, nullNum_04_b, context)
        @Expect(bnGetWord(nullNum_04_r), 0)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_b: CPointer<BIGNUM> = bnNew()
        var nullNum_05_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 200)
        bnSetWord(nullNum_05_b, 0)
        bnGcd(nullNum_05_r, nullNum_05_a, nullNum_05_b, context)
        @Expect(bnGetWord(nullNum_05_r), 200)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        var nullNum_06_b: CPointer<BIGNUM> = bnNew()
        var nullNum_06_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 0)
        bnSetWord(nullNum_06_b, 300)
        bnSetWord(nullNum_06_r, 123456789)
        bnGcd(nullNum_06_r, nullNum_06_a, nullNum_06_b, context)
        @Expect(bnGetWord(nullNum_06_r), 300)

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        var nullNum_07_b: CPointer<BIGNUM> = bnNew()
        var nullNum_07_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 1)
        bnSetWord(nullNum_07_b, 4567)
        bnGcd(nullNum_07_r, nullNum_07_a, nullNum_07_b, context)
        @Expect(bnGetWord(nullNum_07_r), 1)

        var nullNum_08_a: CPointer<BIGNUM> = bnNew()
        var nullNum_08_b: CPointer<BIGNUM> = bnNew()
        var nullNum_08_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_08_a, 123)
        bnSetWord(nullNum_08_b, 1)
        bnSetWord(nullNum_08_r, 111)
        bnGcd(nullNum_08_r, nullNum_08_a, nullNum_08_b, context)
        @Expect(bnGetWord(nullNum_08_r), 1)

        var nullNum_09_a: CPointer<BIGNUM> = bnNew()
        var nullNum_09_b: CPointer<BIGNUM> = bnNew()
        var nullNum_09_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_09_a, 123)
        bnSetWord(nullNum_09_b, 123)
        bnGcd(nullNum_09_r, nullNum_09_a, nullNum_09_b, context)
        @Expect(bnGetWord(nullNum_09_r), 123)

        var nullNum_10_a: CPointer<BIGNUM> = bnNew()
        var nullNum_10_b: CPointer<BIGNUM> = bnNew()
        var nullNum_10_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_10_a, 13)
        bnSetWord(nullNum_10_b, 17)
        bnSetWord(nullNum_10_r, 123456789)
        bnGcd(nullNum_10_r, nullNum_10_a, nullNum_10_b, context)
        @Expect(bnGetWord(nullNum_10_r), 1)

        var nullNum_11_a: CPointer<BIGNUM> = bnNew()
        var nullNum_11_b: CPointer<BIGNUM> = bnNew()
        var nullNum_11_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 1234)
        bnSetWord(nullNum_07_b, 5678)
        bnGcd(nullNum_07_r, nullNum_07_a, nullNum_07_b, context)
        @Expect(bnGetWord(nullNum_07_r), 2)

        var nullNum_12_a: CPointer<BIGNUM> = bnNew()
        var nullNum_12_b: CPointer<BIGNUM> = bnNew()
        var nullNum_12_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_12_a, 1000)
        bnSetWord(nullNum_12_b, 225)
        bnGcd(nullNum_12_r, nullNum_12_a, nullNum_12_b, context)
        @Expect(bnGetWord(nullNum_12_r), 25)
    }

    // 验证: func bnSqr(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a的平方,值储存在r中,r = a * a
    // 1.a为空   2.a为0   3.a为1  4.a为100  5.a为11111
    @TestCase
    public func bignum_test_028():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        bnSqr(nullNum_01_r, nullNum_01_a, context)
        @Expect(bnGetWord(nullNum_01_r), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        bnSqr(nullNum_02_r, nullNum_02_a,context)
        @Expect(bnGetWord(nullNum_02_r), 0)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 1)
        bnSqr(nullNum_03_r, nullNum_03_a, context)
        @Expect(bnGetWord(nullNum_03_r), 1)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 100)
        bnSetWord(nullNum_04_r, 111)
        bnSqr(nullNum_04_r, nullNum_04_a, context)
        @Expect(bnGetWord(nullNum_04_r), 10000)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 11111)
        bnSqr(nullNum_05_r, nullNum_05_a,  context)
        @Expect(bnGetWord(nullNum_05_r), 123454321)

    }

    // 验证: func bnModSqr(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a的平方,再模m,值储存在r中, r = (a * a) % m
    // 1.两个空的大数   2.a为空,m为100   3.a为200,m为空  4.a为0,m为0  5.a为200,m为0  6.a为0,m为300  7.a为1,m为4567
    // 8. a为123,m为1  9.a为123,b为4567 10.a为5,m为25   11.a为5, m为21
    @TestCase
    public func bignum_test_029():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_m: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        try {
            bnModSqr(nullNum_01_r, nullNum_01_a, nullNum_01_m, context)
            @Expect(bnGetWord(nullNum_01_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_m: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_m, 100)
        bnModSqr(nullNum_02_r, nullNum_02_a, nullNum_02_m, context)
        @Expect(bnGetWord(nullNum_02_r), 0)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_m: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 200)
        try {
            bnModSqr(nullNum_03_r, nullNum_03_a, nullNum_03_m, context)
            @Expect(bnGetWord(nullNum_03_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_m: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 0)
        bnSetWord(nullNum_04_m, 0)
        bnSetWord(nullNum_04_r, 111)
        try {
            bnModSqr(nullNum_04_r, nullNum_04_a, nullNum_04_m, context)
            @Expect(bnGetWord(nullNum_04_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_m: CPointer<BIGNUM> = bnNew()
        var nullNum_05_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 200)
        bnSetWord(nullNum_05_m, 0)
        try {
            bnModSqr(nullNum_05_r, nullNum_05_a, nullNum_05_m, context)
            @Expect(bnGetWord(nullNum_05_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false 

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        var nullNum_06_m: CPointer<BIGNUM> = bnNew()
        var nullNum_06_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 0)
        bnSetWord(nullNum_06_m, 300)
        bnSetWord(nullNum_06_r, 123456789)
        bnModSqr(nullNum_06_r, nullNum_06_a, nullNum_06_m, context)
        @Expect(bnGetWord(nullNum_06_r), 0)

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        var nullNum_07_m: CPointer<BIGNUM> = bnNew()
        var nullNum_07_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 1)
        bnSetWord(nullNum_07_m, 4567)
        bnModSqr(nullNum_07_r, nullNum_07_a, nullNum_07_m, context)
        @Expect(bnGetWord(nullNum_07_r), 1)

        var nullNum_08_a: CPointer<BIGNUM> = bnNew()
        var nullNum_08_m: CPointer<BIGNUM> = bnNew()
        var nullNum_08_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_08_a, 123)
        bnSetWord(nullNum_08_m, 1)
        bnSetWord(nullNum_08_r, 111)
        bnModSqr(nullNum_08_r, nullNum_08_a, nullNum_08_m, context)
        @Expect(bnGetWord(nullNum_08_r), 0)

        var nullNum_09_a: CPointer<BIGNUM> = bnNew()
        var nullNum_09_m: CPointer<BIGNUM> = bnNew()
        var nullNum_09_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_09_a, 123)
        bnSetWord(nullNum_09_m, 4567)
        bnModSqr(nullNum_09_r, nullNum_09_a, nullNum_09_m, context)
        @Expect(bnGetWord(nullNum_09_r), 1428)

        var nullNum_10_a: CPointer<BIGNUM> = bnNew()
        var nullNum_10_m: CPointer<BIGNUM> = bnNew()
        var nullNum_10_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_10_a, 5)
        bnSetWord(nullNum_10_m, 25)
        bnModSqr(nullNum_10_r, nullNum_10_a, nullNum_10_m, context)
        @Expect(bnGetWord(nullNum_10_r), 0)

        var nullNum_11_a: CPointer<BIGNUM> = bnNew()
        var nullNum_11_m: CPointer<BIGNUM> = bnNew()
        var nullNum_11_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_11_a, 5)
        bnSetWord(nullNum_11_m, 21)
        bnModSqr(nullNum_11_r, nullNum_11_a, nullNum_11_m, context)
        @Expect(bnGetWord(nullNum_11_r), 4)
    }

    // 验证: func bnExp(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, p: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a的p次方,值储存在r中, r = a^p
    // 1.两个空的大数   2.a为空,p为100   3.a为200,p为空  4.a为0,p为0  5.a为200,p为0  6.a为0,p为300  7.a为1,p为4567
    // 8. a为123,p为1  9.a为123,p为10
    @TestCase
    public func bignum_test_030():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_p: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        bnExp(nullNum_01_r, nullNum_01_a, nullNum_01_p, context)
        @Expect(bnGetWord(nullNum_01_r), 1)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_p: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_p, 100)
        bnExp(nullNum_02_r, nullNum_02_a, nullNum_02_p, context)
        @Expect(bnGetWord(nullNum_02_r), 0)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_p: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 200)
        bnExp(nullNum_03_r, nullNum_03_a, nullNum_03_p, context)
        @Expect(bnGetWord(nullNum_03_r), 1)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_p: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 0)
        bnSetWord(nullNum_04_p, 0)
        bnSetWord(nullNum_04_r, 111)
        bnExp(nullNum_04_r, nullNum_04_a, nullNum_04_p, context)
        @Expect(bnGetWord(nullNum_04_r), 1)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_p: CPointer<BIGNUM> = bnNew()
        var nullNum_05_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 200)
        bnSetWord(nullNum_05_p, 0)
        bnExp(nullNum_05_r, nullNum_05_a, nullNum_05_p, context)
        @Expect(bnGetWord(nullNum_05_r), 1)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        var nullNum_06_p: CPointer<BIGNUM> = bnNew()
        var nullNum_06_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 0)
        bnSetWord(nullNum_06_p, 300)
        bnSetWord(nullNum_06_r, 123456789)
        bnExp(nullNum_06_r, nullNum_06_a, nullNum_06_p, context)
        @Expect(bnGetWord(nullNum_06_r), 0)

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        var nullNum_07_p: CPointer<BIGNUM> = bnNew()
        var nullNum_07_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 1)
        bnSetWord(nullNum_07_p, 4567)
        bnExp(nullNum_07_r, nullNum_07_a, nullNum_07_p, context)
        @Expect(bnGetWord(nullNum_07_r), 1)

        var nullNum_08_a: CPointer<BIGNUM> = bnNew()
        var nullNum_08_p: CPointer<BIGNUM> = bnNew()
        var nullNum_08_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_08_a, 123)
        bnSetWord(nullNum_08_p, 1)
        bnSetWord(nullNum_08_r, 111)
        bnExp(nullNum_08_r, nullNum_08_a, nullNum_08_p, context)
        @Expect(bnGetWord(nullNum_08_r), 123)

        var nullNum_09_a: CPointer<BIGNUM> = bnNew()
        var nullNum_09_p: CPointer<BIGNUM> = bnNew()
        var nullNum_09_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_09_a, 123)
        bnSetWord(nullNum_09_p, 5)
        bnExp(nullNum_09_r, nullNum_09_a, nullNum_09_p, context)
        @Expect(bnGetWord(nullNum_09_r), 28153056843)
    }

    // 验证: func bnModExp(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, p: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a的p次方,再模m,值储存在r中, r = (a ^ p) % m
    // 1.三个空的大数   2.a为空,p为123,m为456   3.a为123,p为空,m为456  4.a为123,p为10,m为空  5.a为0,p为123,m为456
    // 6.a为123,p为0,m为456  7.a为123,p为10,m为0  8.a为1,p为123,m为456  9.a为123,p为1,m为456  10.a为123,p为10,m为1
    // 11.a为3,p为3,m为500  12.a为123,p为10,m为500  13.a为,p为,m为 
    @TestCase
    public func bignum_test_031():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_p: CPointer<BIGNUM> = bnNew()
        var nullNum_01_m: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        try {
            bnModExp(nullNum_01_r, nullNum_01_a, nullNum_01_p, nullNum_01_m, context)
            @Expect(bnGetWord(nullNum_01_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_p: CPointer<BIGNUM> = bnNew()
        var nullNum_02_m: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_p, 123)
        bnSetWord(nullNum_02_m, 456)
        bnModExp(nullNum_02_r, nullNum_02_a, nullNum_02_p, nullNum_02_m, context)
        @Expect(bnGetWord(nullNum_02_r), 0)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_p: CPointer<BIGNUM> = bnNew()
        var nullNum_03_m: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 123)
        bnSetWord(nullNum_03_m, 456)
        bnModExp(nullNum_03_r, nullNum_03_a, nullNum_03_p, nullNum_03_m, context)
        @Expect(bnGetWord(nullNum_03_r), 1)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_p: CPointer<BIGNUM> = bnNew()
        var nullNum_04_m: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 123)
        bnSetWord(nullNum_04_p, 10)
        bnSetWord(nullNum_04_r, 111)
        try {
            bnModExp(nullNum_04_r, nullNum_04_a, nullNum_04_p, nullNum_04_m, context)
            @Expect(bnGetWord(nullNum_04_r), 1)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_p: CPointer<BIGNUM> = bnNew()
        var nullNum_05_m: CPointer<BIGNUM> = bnNew()
        var nullNum_05_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 0)
        bnSetWord(nullNum_05_p, 123)
        bnSetWord(nullNum_05_m, 456)
        bnModExp(nullNum_05_r, nullNum_05_a, nullNum_05_p, nullNum_05_m, context)
        @Expect(bnGetWord(nullNum_05_r), 0)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        var nullNum_06_p: CPointer<BIGNUM> = bnNew()
        var nullNum_06_m: CPointer<BIGNUM> = bnNew()
        var nullNum_06_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 123)
        bnSetWord(nullNum_06_p, 0)
        bnSetWord(nullNum_06_m, 456)
        bnSetWord(nullNum_06_r, 123456789)
        bnModExp(nullNum_06_r, nullNum_06_a, nullNum_06_p, nullNum_05_m, context)
        @Expect(bnGetWord(nullNum_06_r), 1)

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        var nullNum_07_p: CPointer<BIGNUM> = bnNew()
        var nullNum_07_m: CPointer<BIGNUM> = bnNew()
        var nullNum_07_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 123)
        bnSetWord(nullNum_07_p, 10)
        bnSetWord(nullNum_07_m, 0)
        try {
            bnModExp(nullNum_07_r, nullNum_07_a, nullNum_07_p, nullNum_07_m, context)
            @Expect(bnGetWord(nullNum_07_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_08_a: CPointer<BIGNUM> = bnNew()
        var nullNum_08_p: CPointer<BIGNUM> = bnNew()
        var nullNum_08_m: CPointer<BIGNUM> = bnNew()
        var nullNum_08_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_08_a, 1)
        bnSetWord(nullNum_08_p, 123)
        bnSetWord(nullNum_08_m, 456)
        bnSetWord(nullNum_08_r, 111)
        bnModExp(nullNum_08_r, nullNum_08_a, nullNum_08_p, nullNum_08_m, context)
        @Expect(bnGetWord(nullNum_08_r), 1)

        var nullNum_09_a: CPointer<BIGNUM> = bnNew()
        var nullNum_09_p: CPointer<BIGNUM> = bnNew()
        var nullNum_09_m: CPointer<BIGNUM> = bnNew()
        var nullNum_09_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_09_a, 123)
        bnSetWord(nullNum_09_p, 1)
        bnSetWord(nullNum_09_m, 456)
        bnModExp(nullNum_09_r, nullNum_09_a, nullNum_09_p, nullNum_09_m, context)
        @Expect(bnGetWord(nullNum_09_r), 123)

        var nullNum_10_a: CPointer<BIGNUM> = bnNew()
        var nullNum_10_p: CPointer<BIGNUM> = bnNew()
        var nullNum_10_m: CPointer<BIGNUM> = bnNew()
        var nullNum_10_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_10_a, 123)
        bnSetWord(nullNum_10_p, 10)
        bnSetWord(nullNum_10_m, 1)
        bnModExp(nullNum_10_r, nullNum_10_a, nullNum_10_p, nullNum_10_m, context)
        @Expect(bnGetWord(nullNum_10_r), 0)

        var nullNum_11_a: CPointer<BIGNUM> = bnNew()
        var nullNum_11_p: CPointer<BIGNUM> = bnNew()
        var nullNum_11_m: CPointer<BIGNUM> = bnNew()
        var nullNum_11_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_11_a, 3)
        bnSetWord(nullNum_11_p, 3)
        bnSetWord(nullNum_11_m, 27)
        bnModExp(nullNum_11_r, nullNum_11_a, nullNum_11_p, nullNum_11_m, context)
        @Expect(bnGetWord(nullNum_11_r), 0)

        var nullNum_12_a: CPointer<BIGNUM> = bnNew()
        var nullNum_12_p: CPointer<BIGNUM> = bnNew()
        var nullNum_12_m: CPointer<BIGNUM> = bnNew()
        var nullNum_12_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_12_a, 3)
        bnSetWord(nullNum_12_p, 3)
        bnSetWord(nullNum_12_m, 500)
        bnModExp(nullNum_12_r, nullNum_12_a, nullNum_12_p, nullNum_12_m, context)
        @Expect(bnGetWord(nullNum_12_r), 27)

        var nullNum_13_a: CPointer<BIGNUM> = bnNew()
        var nullNum_13_p: CPointer<BIGNUM> = bnNew()
        var nullNum_13_m: CPointer<BIGNUM> = bnNew()
        var nullNum_13_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_13_a, 123)
        bnSetWord(nullNum_13_p, 10)
        bnSetWord(nullNum_13_m, 500)
        bnModExp(nullNum_13_r, nullNum_13_a, nullNum_13_p, nullNum_13_m, context)
        @Expect(bnGetWord(nullNum_13_r), 149)
    }
}