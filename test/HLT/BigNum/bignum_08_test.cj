//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import bignumcj.*
from std import collection.*

/**
 * 验证 大数的复杂计算2
 * public func bnModAdd(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a与b的和,再模m,值储存在r中, r = (a + b) % m
 * public func bnModSub(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a与b的差,再模m,值储存在r中, r = (a - b) % m
 * public func bnModMul(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a与b的积,再模m,值储存在r中,  r =(a * b) % m
 *
 **/
@Test
public class BigNumTestH {
    var context: CPointer<BN_CTX> = bnCtxNew()
    var flag = false
    // 验证: func bnModAdd(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit
    // 1.三个空的大数   2.a为空,b为123,m为456   3.a为123,b为空,m为456  4.a为123,b为456,m为空  5.a为0,b为123,m为456
    // 6.a为123,b为0,m为456  7.a为123,b为456,m为0  8.a为300,p为400,m为1000  9.a为500,p为600,m为1000 
    @TestCase
    public func bignum_test_032():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_b: CPointer<BIGNUM> = bnNew()
        var nullNum_01_m: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        try {
            bnModAdd(nullNum_01_r, nullNum_01_a, nullNum_01_b, nullNum_01_m, context)
            @Expect(bnGetWord(nullNum_01_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_b: CPointer<BIGNUM> = bnNew()
        var nullNum_02_m: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_b, 123)
        bnSetWord(nullNum_02_m, 456)
        bnModAdd(nullNum_02_r, nullNum_02_a, nullNum_02_b, nullNum_02_m, context)
        @Expect(bnGetWord(nullNum_02_r), 123)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_b: CPointer<BIGNUM> = bnNew()
        var nullNum_03_m: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 123)
        bnSetWord(nullNum_03_m, 456)
        bnModAdd(nullNum_03_r, nullNum_03_a, nullNum_03_b, nullNum_03_m, context)
        @Expect(bnGetWord(nullNum_03_r), 123)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_b: CPointer<BIGNUM> = bnNew()
        var nullNum_04_m: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 123)
        bnSetWord(nullNum_04_b, 456)
        bnSetWord(nullNum_04_r, 111)
        try {
            bnModAdd(nullNum_04_r, nullNum_04_a, nullNum_04_b, nullNum_04_m, context)
            @Expect(bnGetWord(nullNum_04_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_b: CPointer<BIGNUM> = bnNew()
        var nullNum_05_m: CPointer<BIGNUM> = bnNew()
        var nullNum_05_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 0)
        bnSetWord(nullNum_05_b, 123)
        bnSetWord(nullNum_05_m, 456)
        bnModAdd(nullNum_05_r, nullNum_05_a, nullNum_05_b, nullNum_05_m, context)
        @Expect(bnGetWord(nullNum_05_r), 123)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        var nullNum_06_b: CPointer<BIGNUM> = bnNew()
        var nullNum_06_m: CPointer<BIGNUM> = bnNew()
        var nullNum_06_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 123)
        bnSetWord(nullNum_06_b, 0)
        bnSetWord(nullNum_06_m, 456)
        bnSetWord(nullNum_06_r, 123456789)
        bnModAdd(nullNum_06_r, nullNum_06_a, nullNum_06_b, nullNum_05_m, context)
        @Expect(bnGetWord(nullNum_06_r), 123)

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        var nullNum_07_b: CPointer<BIGNUM> = bnNew()
        var nullNum_07_m: CPointer<BIGNUM> = bnNew()
        var nullNum_07_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 123)
        bnSetWord(nullNum_07_b, 456)
        bnSetWord(nullNum_07_m, 0)
        try {
            bnModAdd(nullNum_07_r, nullNum_07_a, nullNum_07_b, nullNum_07_m, context)
            @Expect(bnGetWord(nullNum_07_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false    

        var nullNum_08_a: CPointer<BIGNUM> = bnNew()
        var nullNum_08_b: CPointer<BIGNUM> = bnNew()
        var nullNum_08_m: CPointer<BIGNUM> = bnNew()
        var nullNum_08_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_08_a, 300)
        bnSetWord(nullNum_08_b, 400)
        bnSetWord(nullNum_08_m, 1000)
        bnSetWord(nullNum_08_r, 111)
        bnModAdd(nullNum_08_r, nullNum_08_a, nullNum_08_b, nullNum_08_m, context)
        @Expect(bnGetWord(nullNum_08_r), 700)

        var nullNum_09_a: CPointer<BIGNUM> = bnNew()
        var nullNum_09_b: CPointer<BIGNUM> = bnNew()
        var nullNum_09_m: CPointer<BIGNUM> = bnNew()
        var nullNum_09_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_09_a, 500)
        bnSetWord(nullNum_09_b, 600)
        bnSetWord(nullNum_09_m, 1000)
        bnModAdd(nullNum_09_r, nullNum_09_a, nullNum_09_b, nullNum_09_m, context)
        @Expect(bnGetWord(nullNum_09_r), 100)
    }

    // 验证: func bnModSub(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit
    // 1.三个空的大数   2.a为空,b为123,m为456   3.a为123,b为空,m为456  4.a为123,b为456,m为空  5. a为0,b为123,m为456 
    // 6.a为123,b为0,m为456  7.a为123,b为456,m为0  8.a为303,b为404,m为1001  9.a为606,b为505,m为1001  
    // 10.a为1001,b为1212,m为50  11.a为1551,b为1414,m为50
    @TestCase
    public func bignum_test_033():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_b: CPointer<BIGNUM> = bnNew()
        var nullNum_01_m: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        try {
            bnModSub(nullNum_01_r, nullNum_01_a, nullNum_01_b, nullNum_01_m, context)
            @Expect(bnGetWord(nullNum_01_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_b: CPointer<BIGNUM> = bnNew()
        var nullNum_02_m: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_b, 123)
        bnSetWord(nullNum_02_m, 456)
        bnModSub(nullNum_02_r, nullNum_02_a, nullNum_02_b, nullNum_02_m, context)
        @Expect(bnGetWord(nullNum_02_r), 333)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_b: CPointer<BIGNUM> = bnNew()
        var nullNum_03_m: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 123)
        bnSetWord(nullNum_03_m, 456)
        bnModSub(nullNum_03_r, nullNum_03_a, nullNum_03_b, nullNum_03_m, context)
        @Expect(bnGetWord(nullNum_03_r), 123)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_b: CPointer<BIGNUM> = bnNew()
        var nullNum_04_m: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 123)
        bnSetWord(nullNum_04_b, 456)
        bnSetWord(nullNum_04_r, 111)
        try {
            bnModSub(nullNum_04_r, nullNum_04_a, nullNum_04_b, nullNum_04_m, context)
            @Expect(bnGetWord(nullNum_04_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false 

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_b: CPointer<BIGNUM> = bnNew()
        var nullNum_05_m: CPointer<BIGNUM> = bnNew()
        var nullNum_05_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 0)
        bnSetWord(nullNum_05_b, 123)
        bnSetWord(nullNum_05_m, 456)
        bnModSub(nullNum_05_r, nullNum_05_a, nullNum_05_b, nullNum_05_m, context)
        @Expect(bnGetWord(nullNum_05_r), 333)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        var nullNum_06_b: CPointer<BIGNUM> = bnNew()
        var nullNum_06_m: CPointer<BIGNUM> = bnNew()
        var nullNum_06_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 123)
        bnSetWord(nullNum_06_b, 0)
        bnSetWord(nullNum_06_m, 456)
        bnSetWord(nullNum_06_r, 123456789)
        bnModSub(nullNum_06_r, nullNum_06_a, nullNum_06_b, nullNum_05_m, context)
        @Expect(bnGetWord(nullNum_06_r), 123)

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        var nullNum_07_b: CPointer<BIGNUM> = bnNew()
        var nullNum_07_m: CPointer<BIGNUM> = bnNew()
        var nullNum_07_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 123)
        bnSetWord(nullNum_07_b, 456)
        bnSetWord(nullNum_07_m, 0)
        try {
            bnModSub(nullNum_07_r, nullNum_07_a, nullNum_07_b, nullNum_07_m, context)
            @Expect(bnGetWord(nullNum_07_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_08_a: CPointer<BIGNUM> = bnNew()
        var nullNum_08_b: CPointer<BIGNUM> = bnNew()
        var nullNum_08_m: CPointer<BIGNUM> = bnNew()
        var nullNum_08_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_08_a, 303)
        bnSetWord(nullNum_08_b, 404)
        bnSetWord(nullNum_08_m, 1001)
        bnSetWord(nullNum_08_r, 111)
        bnModSub(nullNum_08_r, nullNum_08_a, nullNum_08_b, nullNum_08_m, context)
        @Expect(bnGetWord(nullNum_08_r), 900)

        var nullNum_09_a: CPointer<BIGNUM> = bnNew()
        var nullNum_09_b: CPointer<BIGNUM> = bnNew()
        var nullNum_09_m: CPointer<BIGNUM> = bnNew()
        var nullNum_09_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_09_a, 606)
        bnSetWord(nullNum_09_b, 505)
        bnSetWord(nullNum_09_m, 1001)
        bnModSub(nullNum_09_r, nullNum_09_a, nullNum_09_b, nullNum_09_m, context)
        @Expect(bnGetWord(nullNum_09_r), 101)

        var nullNum_10_a: CPointer<BIGNUM> = bnNew()
        var nullNum_10_b: CPointer<BIGNUM> = bnNew()
        var nullNum_10_m: CPointer<BIGNUM> = bnNew()
        var nullNum_10_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_10_a, 1001)
        bnSetWord(nullNum_10_b, 1212)
        bnSetWord(nullNum_10_m, 50)
        bnModSub(nullNum_10_r, nullNum_10_a, nullNum_10_b, nullNum_10_m, context)
        @Expect(bnGetWord(nullNum_10_r), 39)
        
        var nullNum_11_a: CPointer<BIGNUM> = bnNew()
        var nullNum_11_b: CPointer<BIGNUM> = bnNew()
        var nullNum_11_m: CPointer<BIGNUM> = bnNew()
        var nullNum_11_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_11_a, 1551)
        bnSetWord(nullNum_11_b, 1414)
        bnSetWord(nullNum_11_m, 50)
        bnModSub(nullNum_11_r, nullNum_11_a, nullNum_11_b, nullNum_11_m, context)
        @Expect(bnGetWord(nullNum_11_r), 37)
    }


    // 验证:func bnModMul(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>):  
    // 1.三个空的大数   2.a为空,b为123,m为456   3.a为123,b为空,m为456  4.a为123,b为456,m为空  5. a为0,b为123,m为456 
    // 6.a为123,b为0,m为456  7.a为123,b为456,m为0  8.a为1,b为123,m为456  9.a为123,b为1,m为456  10.a为123,b为456,m为1
    // 11.a为303,b为404,m为1001  12.a为3,b为4,m为1001
    @TestCase
    public func bignum_test_034():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_b: CPointer<BIGNUM> = bnNew()
        var nullNum_01_m: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        try {
            bnModMul(nullNum_01_r, nullNum_01_a, nullNum_01_b, nullNum_01_m, context)
            @Expect(bnGetWord(nullNum_01_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false 

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_b: CPointer<BIGNUM> = bnNew()
        var nullNum_02_m: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_b, 123)
        bnSetWord(nullNum_02_m, 456)
        bnModMul(nullNum_02_r, nullNum_02_a, nullNum_02_b, nullNum_02_m, context)
        @Expect(bnGetWord(nullNum_02_r), 0)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_b: CPointer<BIGNUM> = bnNew()
        var nullNum_03_m: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 123)
        bnSetWord(nullNum_03_m, 456)
        bnModMul(nullNum_03_r, nullNum_03_a, nullNum_03_b, nullNum_03_m, context)
        @Expect(bnGetWord(nullNum_03_r), 0)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_b: CPointer<BIGNUM> = bnNew()
        var nullNum_04_m: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 123)
        bnSetWord(nullNum_04_b, 456)
        bnSetWord(nullNum_04_r, 111)
        try {
            bnModMul(nullNum_04_r, nullNum_04_a, nullNum_04_b, nullNum_04_m, context)
            @Expect(bnGetWord(nullNum_04_r), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false   

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_b: CPointer<BIGNUM> = bnNew()
        var nullNum_05_m: CPointer<BIGNUM> = bnNew()
        var nullNum_05_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 0)
        bnSetWord(nullNum_05_b, 123)
        bnSetWord(nullNum_05_m, 456)
        bnModMul(nullNum_05_r, nullNum_05_a, nullNum_05_b, nullNum_05_m, context)
        @Expect(bnGetWord(nullNum_05_r), 0)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        var nullNum_06_b: CPointer<BIGNUM> = bnNew()
        var nullNum_06_m: CPointer<BIGNUM> = bnNew()
        var nullNum_06_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 123)
        bnSetWord(nullNum_06_b, 0)
        bnSetWord(nullNum_06_m, 456)
        bnSetWord(nullNum_06_r, 123456789)
        bnModMul(nullNum_06_r, nullNum_06_a, nullNum_06_b, nullNum_05_m, context)
        @Expect(bnGetWord(nullNum_06_r), 0)

        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        var nullNum_07_b: CPointer<BIGNUM> = bnNew()
        var nullNum_07_m: CPointer<BIGNUM> = bnNew()
        var nullNum_07_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 123)
        bnSetWord(nullNum_07_b, 456)
        bnSetWord(nullNum_07_m, 0)
        try {
            bnModMul(nullNum_07_r, nullNum_07_a, nullNum_07_b, nullNum_07_m, context)
            @Expect(bnGetWord(nullNum_07_r), 10)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_08_a: CPointer<BIGNUM> = bnNew()
        var nullNum_08_b: CPointer<BIGNUM> = bnNew()
        var nullNum_08_m: CPointer<BIGNUM> = bnNew()
        var nullNum_08_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_08_a, 1)
        bnSetWord(nullNum_08_b, 123)
        bnSetWord(nullNum_08_m, 456)
        bnSetWord(nullNum_08_r, 111)
        bnModMul(nullNum_08_r, nullNum_08_a, nullNum_08_b, nullNum_08_m, context)
        @Expect(bnGetWord(nullNum_08_r), 123)

        var nullNum_09_a: CPointer<BIGNUM> = bnNew()
        var nullNum_09_b: CPointer<BIGNUM> = bnNew()
        var nullNum_09_m: CPointer<BIGNUM> = bnNew()
        var nullNum_09_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_09_a, 123)
        bnSetWord(nullNum_09_b, 1)
        bnSetWord(nullNum_09_m, 456)
        bnModMul(nullNum_09_r, nullNum_09_a, nullNum_09_b, nullNum_09_m, context)
        @Expect(bnGetWord(nullNum_09_r), 123)

        var nullNum_10_a: CPointer<BIGNUM> = bnNew()
        var nullNum_10_b: CPointer<BIGNUM> = bnNew()
        var nullNum_10_m: CPointer<BIGNUM> = bnNew()
        var nullNum_10_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_10_a, 123)
        bnSetWord(nullNum_10_b, 456)
        bnSetWord(nullNum_10_m, 1)
        bnModMul(nullNum_10_r, nullNum_10_a, nullNum_10_b, nullNum_10_m, context)
        @Expect(bnGetWord(nullNum_10_r), 0)
        
        var nullNum_11_a: CPointer<BIGNUM> = bnNew()
        var nullNum_11_b: CPointer<BIGNUM> = bnNew()
        var nullNum_11_m: CPointer<BIGNUM> = bnNew()
        var nullNum_11_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_11_a, 303)
        bnSetWord(nullNum_11_b, 404)
        bnSetWord(nullNum_11_m, 1001)
        bnModMul(nullNum_11_r, nullNum_11_a, nullNum_11_b, nullNum_11_m, context)
        @Expect(bnGetWord(nullNum_11_r), 290)

        var nullNum_12_a: CPointer<BIGNUM> = bnNew()
        var nullNum_12_b: CPointer<BIGNUM> = bnNew()
        var nullNum_12_m: CPointer<BIGNUM> = bnNew()
        var nullNum_12_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_12_a, 3)
        bnSetWord(nullNum_12_b, 4)
        bnSetWord(nullNum_12_m, 1001)
        bnModMul(nullNum_12_r, nullNum_12_a, nullNum_12_b, nullNum_12_m, context)
        @Expect(bnGetWord(nullNum_12_r), 12)
    }
}