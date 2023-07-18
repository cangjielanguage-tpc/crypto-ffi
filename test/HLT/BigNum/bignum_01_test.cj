//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import bignumcj.*
from std import collection.*

/**
 * 验证 大数的创建和释放
 * public func bnNew(): CPointer<BIGNUM> 创建一个空的大数对象
 * public func bnClear(a: CPointer<BIGNUM>): Unit 将 a 中所有项均赋值为 0,但是内存并没有释放
 * public func bnFree(a: CPointer<BIGNUM>): Unit 释放大数对象,每个创建的大数对象都需要释放
 * public func bnClearFree(a: CPointer<BIGNUM>): Unit 相当与将 bnFree 和 bnClear 综合,要不就赋值 0,要不就释放空间
 * public func bnSetWord(a: CPointer<BIGNUM>, w: UInt64): Unit 将整数设置给大数对象
 * public func bnGetWord(a: CPointer<BIGNUM>): UInt64 从大数中提取整数
 *
 **/
@Test
public class BigNumTestA {
    
    // 验证: 创建空的大数-释放  创建空的大数-提取整数
    @TestCase
    public func bignum_test_001():Unit{
        var nullNum_01: CPointer<BIGNUM> = bnNew()
        var nullNum_02: CPointer<BIGNUM> = bnNew()
        var nullNum_03: CPointer<BIGNUM> = bnNew()
        bnClear(nullNum_01) // 相当于没有这个参数, 无法使用
        bnFree(nullNum_02)
        bnClearFree(nullNum_03)

        var nullNum_04: CPointer<BIGNUM> = bnNew()
        var getNum_04:UInt64 = bnGetWord(nullNum_04)
        @Expect(getNum_04, 0)
    }

    // 验证: 创建空的大数-设置整数-提取整数-释放  创建空的大数-设置整数-释放-提取整数
    @TestCase
    public func bignum_test_002():Unit{
        var nullNum_01: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_01, 100)
        var getNum_01: UInt64 = bnGetWord(nullNum_01)
        @Expect(getNum_01, 100)
        bnClear(nullNum_01)
        @Expect(bnGetWord(nullNum_01), 0)
        
        var nullNum_02: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02, 100)
        var getNum_02: UInt64 = bnGetWord(nullNum_02)
        @Expect(getNum_02, 100)
        bnFree(nullNum_02)
        @Expect(bnGetWord(nullNum_02), 0)

        var nullNum_03: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03, 100)
        var getNum_03: UInt64 = bnGetWord(nullNum_03)
        @Expect(getNum_03, 100)
        bnClearFree(nullNum_03)
        @Expect(bnGetWord(nullNum_03), 0)

        var nullNum_04: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04, 200)
        bnClear(nullNum_04)
        var getNum_04: UInt64 = bnGetWord(nullNum_04)
        @Expect(getNum_04, 0)
        @Expect(bnGetWord(nullNum_04), 0)

        var nullNum_05: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05, 200)
        bnFree(nullNum_05)
        var getNum_05: UInt64 = bnGetWord(nullNum_05)
        @Expect(getNum_05, 0)
        @Expect(bnGetWord(nullNum_04), 0)

        var nullNum_06: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06, 200)
        bnClearFree(nullNum_06)
        var getNum_06: UInt64 = bnGetWord(nullNum_06)
        @Expect(getNum_06, 0)
        @Expect(bnGetWord(nullNum_04), 0)
    }

    // 验证: 创建空的大数-设置整数-设置整数-提取整数-提取整数-释放-设置整数-释放-提取整数
    @TestCase
    public func bignum_test_003():Unit{
        var nullNum_01: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_01, 100)
        bnSetWord(nullNum_01, 200)
        var getNum_01_1: UInt64 = bnGetWord(nullNum_01)
        @Expect(getNum_01_1, 200)
        var getNum_01_2: UInt64 = bnGetWord(nullNum_01)
        @Expect(getNum_01_2, 200)
        bnClear(nullNum_01)
        bnSetWord(nullNum_01, 300)
        bnClear(nullNum_01)
        var getNum_01_3: UInt64 = bnGetWord(nullNum_01)
        @Expect(getNum_01_3, 0)

        var nullNum_02: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02, 100)
        bnSetWord(nullNum_02, 200)
        var getNum_02_1: UInt64 = bnGetWord(nullNum_02)
        @Expect(getNum_02_1, 200)
        var getNum_02_2: UInt64 = bnGetWord(nullNum_02)
        @Expect(getNum_02_2, 200)
        bnFree(nullNum_02)
        //bnSetWord(nullNum_02, 300)
        //bnFree(nullNum_02)
        var getNum_02_3: UInt64 = bnGetWord(nullNum_02)
        @Expect(getNum_02_3, 0)

        var nullNum_03: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03, 100)
        bnSetWord(nullNum_03, 200)
        var getNum_03_1: UInt64 = bnGetWord(nullNum_03)
        @Expect(getNum_03_1, 200)
        var getNum_03_2: UInt64 = bnGetWord(nullNum_03)
        @Expect(getNum_03_2, 200)
        bnClearFree(nullNum_03)
        //bnSetWord(nullNum_03, 300)
        //bnClearFree(nullNum_03)
        var getNum_03_3: UInt64 = bnGetWord(nullNum_03)
        @Expect(getNum_03_3, 0)
    }
}