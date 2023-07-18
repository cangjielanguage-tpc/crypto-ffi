//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import bignumcj.*
from std import collection.*

/**
 * 验证 两个大数的基础计算2 和 上下文
 * public func bnDiv(dv: CPointer<BIGNUM>, rem: CPointer<BIGNUM>, m: CPointer<BIGNUM>, d: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a与d的商,值储存在dv中,余数储存在rem中, dv = a / d , rem = a % d
 * public func bnNnmod(r: CPointer<BIGNUM>, m: CPointer<BIGNUM>, d: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 计算a与m的模,并且结果如果小于0,就加上m,值储存在r中, r = ( (a % m) + m) % m 
 **/
@Test
public class BigNumTestF {
    var flag = false
    var context: CPointer<BN_CTX> = bnCtxNew()
    // 验证: func bnDiv(dv: CPointer<BIGNUM>, rem: CPointer<BIGNUM>, m: CPointer<BIGNUM>, d: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit 
    // 1.两个空的大数   2.m为空,d为100   3.m为200,d为空  4.m为0,d为0  5.m为200,d为0  6.m为0,d为300  7.m为1,d为4567  8.m为123,d为1  9.m为123233456,d为4567
    @TestCase
    public func bignum_test_025():Unit{
        var nullNum_01_m: CPointer<BIGNUM> = bnNew()
        var nullNum_01_d: CPointer<BIGNUM> = bnNew()
        var nullNum_01_rem: CPointer<BIGNUM> = bnNew()
        var nullNum_01_dv: CPointer<BIGNUM> = bnNew()
        try {
            bnDiv(nullNum_01_dv, nullNum_01_rem, nullNum_01_m, nullNum_01_d, context)
            @Expect(bnGetWord(nullNum_01_rem), 0)
            @Expect(bnGetWord(nullNum_01_dv), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
        
        var nullNum_02_m: CPointer<BIGNUM> = bnNew()
        var nullNum_02_d: CPointer<BIGNUM> = bnNew()
        var nullNum_02_rem: CPointer<BIGNUM> = bnNew()
        var nullNum_02_dv: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_d, 100)
        bnDiv(nullNum_02_dv, nullNum_02_rem, nullNum_02_m, nullNum_02_d, context)
        @Expect(bnGetWord(nullNum_02_rem), 0)
        @Expect(bnGetWord(nullNum_02_dv), 0)

        var nullNum_03_m: CPointer<BIGNUM> = bnNew()
        var nullNum_03_d: CPointer<BIGNUM> = bnNew()
        var nullNum_03_rem: CPointer<BIGNUM> = bnNew()
        var nullNum_03_dv: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_m, 200)
        bnSetWord(nullNum_03_rem, 123)
        try {
            bnDiv(nullNum_03_dv, nullNum_03_rem, nullNum_03_m, nullNum_03_d, context)
            @Expect(bnGetWord(nullNum_03_rem), 123)
            @Expect(bnGetWord(nullNum_03_dv), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_04_m: CPointer<BIGNUM> = bnNew()
        var nullNum_04_d: CPointer<BIGNUM> = bnNew()
        var nullNum_04_rem: CPointer<BIGNUM> = bnNew()
        var nullNum_04_dv: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_m, 0)
        bnSetWord(nullNum_04_d, 0)
        bnSetWord(nullNum_04_rem, 234)
        try {
            bnDiv(nullNum_04_dv, nullNum_04_rem, nullNum_04_m, nullNum_04_d, context)
            @Expect(bnGetWord(nullNum_04_rem), 234)
            @Expect(bnGetWord(nullNum_04_dv), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_05_m: CPointer<BIGNUM> = bnNew()
        var nullNum_05_d: CPointer<BIGNUM> = bnNew()
        var nullNum_05_rem: CPointer<BIGNUM> = bnNew()
        var nullNum_05_dv: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_m, 200)
        bnSetWord(nullNum_05_d, 0)
        try {
            bnDiv(nullNum_05_dv, nullNum_05_rem, nullNum_05_m, nullNum_05_d, context)
            @Expect(bnGetWord(nullNum_05_rem), 0)
            @Expect(bnGetWord(nullNum_05_dv), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_06_m: CPointer<BIGNUM> = bnNew()
        var nullNum_06_d: CPointer<BIGNUM> = bnNew()
        var nullNum_06_rem: CPointer<BIGNUM> = bnNew()
        var nullNum_06_dv: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_m, 0)
        bnSetWord(nullNum_06_d, 300)
        bnSetWord(nullNum_06_rem, 123456789)
        bnDiv(nullNum_06_dv, nullNum_06_rem, nullNum_06_m, nullNum_06_d, context)
        @Expect(bnGetWord(nullNum_06_rem), 0)
        @Expect(bnGetWord(nullNum_06_dv), 0)

        var nullNum_07_m: CPointer<BIGNUM> = bnNew()
        var nullNum_07_d: CPointer<BIGNUM> = bnNew()
        var nullNum_07_rem: CPointer<BIGNUM> = bnNew()
        var nullNum_07_dv: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_m, 1)
        bnSetWord(nullNum_07_d, 4567)
        bnSetWord(nullNum_07_dv, 6666)
        bnDiv(nullNum_07_dv, nullNum_07_rem, nullNum_07_m, nullNum_07_d, context)
        @Expect(bnGetWord(nullNum_07_rem), 1)
        @Expect(bnGetWord(nullNum_07_dv), 0)

        var nullNum_08_m: CPointer<BIGNUM> = bnNew()
        var nullNum_08_d: CPointer<BIGNUM> = bnNew()
        var nullNum_08_rem: CPointer<BIGNUM> = bnNew()
        var nullNum_08_dv: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_08_m, 123)
        bnSetWord(nullNum_08_d, 1)
        bnSetWord(nullNum_08_rem, 345)
        bnDiv(nullNum_08_dv, nullNum_08_rem, nullNum_08_m, nullNum_08_d, context)
        @Expect(bnGetWord(nullNum_08_rem), 0)
        @Expect(bnGetWord(nullNum_08_dv), 123)

        var nullNum_09_m: CPointer<BIGNUM> = bnNew()
        var nullNum_09_d: CPointer<BIGNUM> = bnNew()
        var nullNum_09_rem: CPointer<BIGNUM> = bnNew()
        var nullNum_09_dv: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_09_m, 123233456)
        bnSetWord(nullNum_09_d, 4567)
        bnDiv(nullNum_09_dv, nullNum_09_rem, nullNum_09_m, nullNum_09_d, context)
        @Expect(bnGetWord(nullNum_09_rem), 2095)
        @Expect(bnGetWord(nullNum_09_dv), 26983)
    }

    // 验证: func bnNnmod(r: CPointer<BIGNUM>, m: CPointer<BIGNUM>, d: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit
    // 1.两个空的大数   2.m为空,d为100   3.m为200,d为空  4.m为0,d为0  5.m为200,d为0  6.m为0,d为300  7.m为1,d为4567  8.m为123,d为1  9.m为123233456,d为4567
    @TestCase
    public func bignum_test_026():Unit{
        var nullNum_01_m: CPointer<BIGNUM> = bnNew()
        var nullNum_01_d: CPointer<BIGNUM> = bnNew()
        var nullNum_01_rem: CPointer<BIGNUM> = bnNew()
        try {
            bnNnmod(nullNum_01_rem, nullNum_01_m, nullNum_01_d, context)
            @Expect(bnGetWord(nullNum_01_rem), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_02_m: CPointer<BIGNUM> = bnNew()
        var nullNum_02_d: CPointer<BIGNUM> = bnNew()
        var nullNum_02_rem: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_d, 100)
        bnSetWord(nullNum_02_rem, 222)
        bnNnmod(nullNum_02_rem, nullNum_02_m, nullNum_02_d, context)
        @Expect(bnGetWord(nullNum_02_rem), 0)

        var nullNum_03_m: CPointer<BIGNUM> = bnNew()
        var nullNum_03_d: CPointer<BIGNUM> = bnNew()
        var nullNum_03_rem: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_m, 200)
        bnSetWord(nullNum_03_rem, 123)
        try {
            bnNnmod(nullNum_03_rem, nullNum_03_m, nullNum_03_d, context)
            @Expect(bnGetWord(nullNum_03_rem), 123)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var nullNum_04_m: CPointer<BIGNUM> = bnNew()
        var nullNum_04_d: CPointer<BIGNUM> = bnNew()
        var nullNum_04_rem: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_m, 0)
        bnSetWord(nullNum_04_d, 0)
        bnSetWord(nullNum_04_rem, 234)
        try {
            bnNnmod(nullNum_04_rem, nullNum_04_m, nullNum_04_d, context)
            @Expect(bnGetWord(nullNum_04_rem), 234)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
        
        var nullNum_05_m: CPointer<BIGNUM> = bnNew()
        var nullNum_05_d: CPointer<BIGNUM> = bnNew()
        var nullNum_05_rem: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_m, 200)
        bnSetWord(nullNum_05_d, 0)
        try {
            bnNnmod(nullNum_05_rem, nullNum_05_m, nullNum_05_d, context)
            @Expect(bnGetWord(nullNum_05_rem), 0)
        } catch (ex: Exception){
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
        
        var nullNum_06_m: CPointer<BIGNUM> = bnNew()
        var nullNum_06_d: CPointer<BIGNUM> = bnNew()
        var nullNum_06_rem: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_m, 0)
        bnSetWord(nullNum_06_d, 300)
        bnSetWord(nullNum_06_rem, 123456789)
        bnNnmod(nullNum_06_rem, nullNum_06_m, nullNum_06_d, context)
        @Expect(bnGetWord(nullNum_06_rem), 0)

        var nullNum_07_m: CPointer<BIGNUM> = bnNew()
        var nullNum_07_d: CPointer<BIGNUM> = bnNew()
        var nullNum_07_rem: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_m, 1)
        bnSetWord(nullNum_07_d, 4567)
        bnNnmod(nullNum_07_rem, nullNum_07_m, nullNum_07_d, context)
        @Expect(bnGetWord(nullNum_07_rem), 1)

        var nullNum_08_m: CPointer<BIGNUM> = bnNew()
        var nullNum_08_d: CPointer<BIGNUM> = bnNew()
        var nullNum_08_rem: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_08_m, 123)
        bnSetWord(nullNum_08_d, 1)
        bnSetWord(nullNum_08_rem, 345)
        bnNnmod(nullNum_08_rem, nullNum_08_m, nullNum_08_d, context)
        @Expect(bnGetWord(nullNum_08_rem), 0)

        var nullNum_09_m: CPointer<BIGNUM> = bnNew()
        var nullNum_09_d: CPointer<BIGNUM> = bnNew()
        var nullNum_09_rem: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_09_m, 123233456)
        bnSetWord(nullNum_09_d, 4567)
        bnNnmod(nullNum_09_rem, nullNum_09_m, nullNum_09_d, context)
        @Expect(bnGetWord(nullNum_09_rem), 2095)
    }
}