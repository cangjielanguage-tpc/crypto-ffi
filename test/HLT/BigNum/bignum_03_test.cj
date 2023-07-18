//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import bignumcj.*
from std import collection.*

/**
 * 验证 对大数的值进行比较
 * public func bnCmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32 比较两个大数
 * public func bnUcmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32 判断 a 与 b 的绝对值是否相等
 * public func bnIsZero(a: CPointer<BIGNUM>): Bool 判断 a 是不是为 0
 * public func bnIsOne(a: CPointer<BIGNUM>): Bool 判断 a 是不是 1
 * public func bnIsWord(a: CPointer<BIGNUM>, w: UInt64): Bool 判断 a 是不是值 w
 * public func bnIsOdd(a: CPointer<BIGNUM>): Bool 判断a是不是一个奇数
 *
 **/
@Test
public class BigNumTestC {
    
    // 验证: public func bnCmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32 
    // a < b return -1   a == b return 0    a > b return 1
    // 1.两个空的大数  2.a为空,b正常  3.a正常,b为空  4.a为0,b为1  5.a为100,b为50
    @TestCase
    public func bignum_test_009():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_b: CPointer<BIGNUM> = bnNew()
        @Expect(bnCmp(nullNum_01_a, nullNum_01_b), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_b, 222)
        @Expect(bnCmp(nullNum_02_a, nullNum_02_b), -1)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 333)
        @Expect(bnCmp(nullNum_03_a, nullNum_03_b), 1)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 0)
        bnSetWord(nullNum_04_b, 1)
        @Expect(bnCmp(nullNum_04_a, nullNum_04_b), -1)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 100)
        bnSetWord(nullNum_05_b, 50)
        @Expect(bnCmp(nullNum_05_a, nullNum_05_b), 1)
    }

    // 验证: public func bnUcmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32
    // |a| < |b| return -1    |a| == |b| return 0    |a| > |b| return 1
    // 1.两个空的大数  2.a为空,b正常  3.a正常,b为空  4.a为0,b为0  5.a为100,b为50  6.a为200,b为200
    @TestCase
    public func bignum_test_010():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_b: CPointer<BIGNUM> = bnNew()
        @Expect(bnUcmp(nullNum_01_a, nullNum_01_b), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_b, 222)
        @Expect(bnUcmp(nullNum_02_a, nullNum_02_b), -1)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 333)
        @Expect(bnUcmp(nullNum_03_a, nullNum_03_b), 1)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 0)
        bnSetWord(nullNum_04_b, 0)
        @Expect(bnUcmp(nullNum_04_a, nullNum_04_b), 0)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 100)
        bnSetWord(nullNum_05_b, 50)
        @Expect(bnUcmp(nullNum_05_a, nullNum_05_b), 1)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        var nullNum_06_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 543)
        bnSetWord(nullNum_06_b, 543)
        @Expect(bnUcmp(nullNum_06_a, nullNum_06_b), 0)
    }

    // 验证: public func bnIsZero(a: CPointer<BIGNUM>): Bool
    // 1.a为空  2.a为0  3.a为100
    @TestCase
    public func bignum_test_011():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        @Expect(bnIsZero(nullNum_01_a))

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        @Expect(bnIsZero(nullNum_02_a))

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 100)
        @Expect(bnIsZero(nullNum_03_a), false)
    }

    // 验证: public func bnIsOne(a: CPointer<BIGNUM>): Bool
    // 1.a为空  2.a为0  3.a为1  4.a为100
    @TestCase
    public func bignum_test_012():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        @Expect(bnIsOne(nullNum_01_a), false)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        @Expect(bnIsOne(nullNum_02_a), false)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 1)
        @Expect(bnIsOne(nullNum_03_a))

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 0)
        @Expect(bnIsOne(nullNum_04_a), false)
    }

    // 验证: public func bnIsWord(a: CPointer<BIGNUM>, w: UInt64): Bool
    // 1.a为空,w为0  2.a为0,w为0  3.a为1,w为1  4.a为123456,w为123456  5.a为123456,w为7
    @TestCase
    public func bignum_test_013():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        @Expect(bnIsWord(nullNum_01_a, 0))

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        @Expect(bnIsWord(nullNum_02_a, 0))

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 1)
        @Expect(bnIsWord(nullNum_03_a, 1))

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 123456)
        @Expect(bnIsWord(nullNum_04_a, 123456))

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 123456)
        @Expect(bnIsWord(nullNum_05_a, 7), false)
    }

    // 验证: public func bnIsOdd(a: CPointer<BIGNUM>): Bool
    // 1.a为空  2.a为0  3.a为1  4.a为100  5.a为11111
    @TestCase
    public func bignum_test_014():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        @Expect(bnIsOdd(nullNum_01_a), false)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        @Expect(bnIsOdd(nullNum_02_a), false)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 1)
        @Expect(bnIsOdd(nullNum_03_a))

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 100)
        @Expect(bnIsOdd(nullNum_04_a), false)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 111111)
        @Expect(bnIsOdd(nullNum_05_a))
    }
}