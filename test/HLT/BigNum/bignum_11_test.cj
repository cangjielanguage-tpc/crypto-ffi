//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import bignumcj.*
from std import collection.*

/**
 * 验证 位置相关操作
 * public func bnSetBit(a: CPointer<BIGNUM>, n: Int32): Unit 将a中的第n位设置为1,假如a小于n位将扩展
 * public func bnClearBit(a: CPointer<BIGNUM>, n: Int32): Unit 将 a 中的第 n 为设置为 0,假如 a 小于 n 位,a 保持不变
 * public func bnIsBit(a: CPointer<BIGNUM>, n: Int32): Bool 测试a中的第n位是否已经设置
 * public func bnMaskBit(a: CPointer<BIGNUM>, n: Int32): Unit 将a截断至n位,假如a小于n位将出错
 *
 **/
@Test
public class BigNumTestK {
    var flag = false
    // 验证: func bnSetBit(a: CPointer<BIGNUM>, n: Int32): Unit 将a中的第n位设置为1,假如a小于n位将扩展
    // 验证: func bnClearBit(a: CPointer<BIGNUM>, n: Int32): Unit 将 a 中的第 n 为设置为 0,假如 a 小于 n 位,a 保持不变
    // 验证: func bnIsBit(a: CPointer<BIGNUM>, n: Int32): Bool 测试a中的第n位是否已经设置
    @TestCase
    public func bignum_test_045():Unit{
        // 1.a为空,n为1  创建-测试-清空-测试-设置-测试
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        @Expect(bnIsBit(nullNum_01_a, 1), false)
        try {
            bnClearBit(nullNum_01_a, 1)
        } catch (ex: Exception){
            flag = true
        }
        @Expect(flag)
        flag = false
        @Expect(bnIsBit(nullNum_01_a, 1), false)
        bnSetBit(nullNum_01_a, 1)
        @Expect(bnIsBit(nullNum_01_a, 1))

        // 2.a为12345,n为0  创建并赋值-测试-清空-测试-设置-测试-清空-测试
        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 12345) // 11 0000 0011 1001
        @Expect(bnIsBit(nullNum_02_a, 0))
        bnClearBit(nullNum_02_a, 0)
        @Expect(bnIsBit(nullNum_02_a, 0), false)
        bnSetBit(nullNum_02_a, 0)
        @Expect(bnIsBit(nullNum_02_a, 0))
        bnClearBit(nullNum_02_a, 1)
        @Expect(bnIsBit(nullNum_02_a, 0))

        // 3.a为12345,n为1  创建并赋值-测试-清空-测试-设置-测试-清空-测试
        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 12345) // 11 0000 0011 1001
        @Expect(bnIsBit(nullNum_03_a, 1), false)
        bnClearBit(nullNum_03_a, 1)
        @Expect(bnIsBit(nullNum_03_a, 1), false)
        bnSetBit(nullNum_03_a, 1)
        @Expect(bnIsBit(nullNum_03_a, 1))
        bnClearBit(nullNum_03_a, 1)
        @Expect(bnIsBit(nullNum_03_a, 1), false)

        // 4.a为12345,n为-1  创建并赋值-测试-清空-测试-设置-测试-清空-测试
        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 12345) // 11 0000 0011 1001
        @Expect(bnIsBit(nullNum_04_a, -1), false)
        try {
            bnClearBit(nullNum_04_a, -1)
        } catch (ex: Exception){
            flag = true
        }
        @Expect(flag)
        flag = false
        try {
            bnSetBit(nullNum_04_a, -1)
        } catch (ex: Exception){
            flag = true
        }
        @Expect(flag)
        flag = false

        // 5.a为12345,n为5  创建并赋值-测试-清空-测试-设置-测试-清空-测试
        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 12345) // 11 0000 0011 1001
        @Expect(bnIsBit(nullNum_05_a, 5))
        bnClearBit(nullNum_05_a, 5)
        @Expect(bnIsBit(nullNum_05_a, 5), false)
        bnSetBit(nullNum_05_a, 5)
        @Expect(bnIsBit(nullNum_05_a, 5))
        bnClearBit(nullNum_05_a, 5)
        @Expect(bnIsBit(nullNum_05_a, 5), false)

        // 6.a为12345,n为15  创建并赋值-测试-清空-测试-设置-测试-清空-测试
        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 12345) // 11 0000 0011 1001
        @Expect(bnIsBit(nullNum_06_a, 15), false)
        bnClearBit(nullNum_06_a, 15)
        @Expect(bnIsBit(nullNum_06_a, 15), false)
        bnSetBit(nullNum_06_a, 15)
        @Expect(bnIsBit(nullNum_06_a, 15))
        @Expect(bnGetWord(nullNum_06_a), 45113)
        bnClearBit(nullNum_06_a, 15)
        @Expect(bnIsBit(nullNum_06_a, 15), false)

        // 7.a为12345,n为31  创建并赋值-测试-清空-测试-设置-测试-清空-测试
        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 12345) // 11 0000 0011 1001
        @Expect(bnIsBit(nullNum_07_a, 31), false)
        bnClearBit(nullNum_07_a, 31)
        @Expect(bnIsBit(nullNum_07_a, 31), false)
        bnSetBit(nullNum_07_a, 31)
        @Expect(bnIsBit(nullNum_07_a, 31))
        @Expect(bnGetWord(nullNum_07_a), 2147495993)
        bnClearBit(nullNum_07_a, 31)
        @Expect(bnIsBit(nullNum_07_a, 31), false)
    }

    // 验证: func bnMaskBit(a: CPointer<BIGNUM>, n: Int32): Unit 将a截断至n位,假如a小于n位将出错
    // 1.a为空,n为1   2.a为12345,n为0   3.a为12345,n为1  4.a为12345,n为-1  5.a为12345,n为5  6.a为12345,n为6
    @TestCase
    public func bignum_test_046():Unit{
        // 1.a为空,n为1  
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        try {
            bnMaskBit(nullNum_01_a, 1)
        } catch (ex: Exception){
            flag = true
        }
        @Expect(flag)
        flag = false

        // 2.a为12345,n为0  
        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 12345) // 11 0000 0011 1001
        bnMaskBit(nullNum_02_a, 0)
        @Expect(bnGetWord(nullNum_02_a), 0)

        // 3.a为12345,n为1  
        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 12345) // 11 0000 0011 1001
        bnMaskBit(nullNum_03_a, 1)
        @Expect(bnGetWord(nullNum_03_a), 1)

        // 4.a为12345,n为-1  
        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 12345) // 11 0000 0011 1001
        try {
            bnMaskBit(nullNum_04_a, -1)
        } catch (ex: Exception){
            flag = true
        }
        @Expect(flag)
        flag = false

        // 5.a为12345,n为5  
        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 12345) // 11 0000 0011 1001
        bnMaskBit(nullNum_05_a, 5)
        @Expect(bnGetWord(nullNum_05_a), 25)

        // 6.a为12345,n为15  
        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 12345) // 11 0000 0011 1001
        bnMaskBit(nullNum_06_a, 15)
        @Expect(bnGetWord(nullNum_06_a), 12345)

        // 7.a为12345,n为16  
        var nullNum_07_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_07_a, 12345) // 11 0000 0011 1001
        bnMaskBit(nullNum_07_a, 16)
        @Expect(bnGetWord(nullNum_07_a), 12345)
    }
}