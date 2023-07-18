//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import bignumcj.*
from std import collection.*

/**
 * 验证 位置相关操作
 * 
 * public func bnLshift1(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>): Unit a左移1位,结果存于r
 * public func bnRshift1(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>): Unit a右移1位,结果存于r
 * public func bnLshift(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, n: Int32): Unit a左移n位,结果存于r
 * public func bnRshift(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, n: Int32): Unit a右移n位,结果存于r
 **/
@Test
public class BigNumTestL {
    
    // 验证: func bnLshift1(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>): Unit a左移1位,结果存于r
    // 验证: func bnRshift1(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>): Unit a右移1位,结果存于r
    // 1.a为空   2.a为123456   3.a为0  4.a为1
    @TestCase
    public func bignum_test_047():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        bnLshift1(nullNum_01_r, nullNum_01_a)
        @Expect(bnGetWord(nullNum_01_r), 0)
        bnRshift1(nullNum_01_r, nullNum_01_a)
        @Expect(bnGetWord(nullNum_01_r), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 12345) // 11 0000 0011 1001
        bnLshift1(nullNum_02_r, nullNum_02_a)
        @Expect(bnGetWord(nullNum_02_r), 24690)
        bnRshift1(nullNum_02_r, nullNum_02_a)
        @Expect(bnGetWord(nullNum_02_r), 6172)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 0)
        bnLshift1(nullNum_03_r, nullNum_03_a)
        @Expect(bnGetWord(nullNum_03_r), 0)
        bnRshift1(nullNum_03_r, nullNum_03_a)
        @Expect(bnGetWord(nullNum_03_r), 0)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 1)
        bnLshift1(nullNum_04_r, nullNum_04_a)
        @Expect(bnGetWord(nullNum_04_r), 2)
        bnRshift1(nullNum_04_r, nullNum_04_a)
        @Expect(bnGetWord(nullNum_04_r), 0)
    }

    // 验证: func bnLshift(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, n: Int32): Unit a左移n位,结果存于r
    // 验证: func bnRshift(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, n: Int32): Unit a右移n位,结果存于r
    // 1.a为空,n为0   2.a为12345,n为0   3.a为12345,n为10  4.a为12345,n为5  5.a为0,n为5 
    @TestCase
    public func bignum_test_048():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_r: CPointer<BIGNUM> = bnNew()
        bnLshift(nullNum_01_r, nullNum_01_a, 0)
        @Expect(bnGetWord(nullNum_01_r), 0)
        bnRshift(nullNum_01_r, nullNum_01_a, 0)
        @Expect(bnGetWord(nullNum_01_r), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 12345) // 11 0000 0011 1001
        bnLshift(nullNum_02_r, nullNum_02_a, 0)
        @Expect(bnGetWord(nullNum_02_r), 12345)
        bnRshift(nullNum_02_r, nullNum_02_a, 0)
        @Expect(bnGetWord(nullNum_02_r), 12345)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 12345)
        bnLshift(nullNum_03_r, nullNum_03_a, 10)
        @Expect(bnGetWord(nullNum_03_r), 12641280)
        bnRshift(nullNum_03_r, nullNum_03_a, 10)
        @Expect(bnGetWord(nullNum_03_r), 12)
        bnRshift(nullNum_03_r, nullNum_03_a, 16)
        @Expect(bnGetWord(nullNum_03_r), 0)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 12345)
        bnLshift(nullNum_04_r, nullNum_04_a, 5)
        @Expect(bnGetWord(nullNum_04_r), 395040)
        bnRshift(nullNum_04_r, nullNum_04_a, 5)
        @Expect(bnGetWord(nullNum_04_r), 385)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_r: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 0)
        bnLshift(nullNum_05_r, nullNum_05_a, 5)
        @Expect(bnGetWord(nullNum_05_r), 0)
        bnRshift(nullNum_05_r, nullNum_05_a, 5)
        @Expect(bnGetWord(nullNum_05_r), 0)
    }

}