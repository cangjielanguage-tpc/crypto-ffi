//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import bignumcj.*
from std import collection.*

/**
 * 验证 大数的复制交换、信息获取操作
 * public func bnCopy(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): CPointer<BIGNUM> 将 b 复制给 a ,正确返回 a
 * public func bnDup(a: CPointer<BIGNUM>): CPointer<BIGNUM> 新建一个 BIGNUM 结构,将 a 复制给新建结构返回
 * public func bnSwap(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit 交换 a,b
 * public func bnValueOne(): CPointer<BIGNUM> 返回一个为 1 的大数
 * public func bnNumBitsWord(a: UInt64): Int32 返回有意义比特的位数,例如 0x00000111 为 9
 * public func bnNumBits(a: CPointer<BIGNUM>): Int32 返回 a 占用的比特数
 *
 **/
@Test
public class BigNumTestB {
    
    // 验证: func bnCopy(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): CPointer<BIGNUM>
    // 1.两个空的大数  2.a为空, b正常  3.a正常,b为空  4.a为100,b为1000  5.a为0,b为0
    @TestCase
    public func bignum_test_004():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_b: CPointer<BIGNUM> = bnNew()
        var resultNum_01: CPointer<BIGNUM> = bnCopy(nullNum_01_a, nullNum_01_b)
        @Expect(bnGetWord(nullNum_01_b), bnGetWord(resultNum_01))

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_b, 222)
        var resultNum_02: CPointer<BIGNUM> = bnCopy(nullNum_02_a, nullNum_02_b)
        @Expect(bnGetWord(nullNum_02_b), bnGetWord(resultNum_02))

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 333)
        var resultNum_03: CPointer<BIGNUM> = bnCopy(nullNum_03_a, nullNum_03_b)
        @Expect(bnGetWord(nullNum_03_b), bnGetWord(resultNum_03))

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 100)
        bnSetWord(nullNum_04_b, 1000)
        var resultNum_04: CPointer<BIGNUM> = bnCopy(nullNum_04_a, nullNum_04_b)
        @Expect(bnGetWord(nullNum_04_b), bnGetWord(resultNum_04))

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 0)
        bnSetWord(nullNum_05_b, 0)
        var resultNum_05: CPointer<BIGNUM> = bnCopy(nullNum_05_a, nullNum_05_b)
        @Expect(bnGetWord(nullNum_05_b), bnGetWord(resultNum_05))
    }

    // 验证: func bnDup(a: CPointer<BIGNUM>): CPointer<BIGNUM>
    // 1.a为空  2.a为0  3.a为54321
    @TestCase
    public func bignum_test_005():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var resultNum_01: CPointer<BIGNUM> = bnDup(nullNum_01_a)
        @Expect(bnGetWord(nullNum_01_a), bnGetWord(resultNum_01))

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        var resultNum_02: CPointer<BIGNUM> = bnDup(nullNum_02_a)
        @Expect(bnGetWord(nullNum_02_a), bnGetWord(resultNum_02))

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 54321)
        var resultNum_03: CPointer<BIGNUM> = bnDup(nullNum_03_a)
        @Expect(bnGetWord(nullNum_03_a), bnGetWord(resultNum_03))
    }

    // 验证: func bnSwap(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit
    // 1.两个空的大数  2.a为空,b正常  3.a正常,b为空  4.a为0,b为1  5.a为100,b为50  6.a为543,b为543
    @TestCase
    public func bignum_test_006():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var nullNum_01_b: CPointer<BIGNUM> = bnNew()
        // 报错？
        bnSwap(nullNum_01_a, nullNum_01_b)
        @Expect(bnGetWord(nullNum_01_b), 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        var nullNum_02_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_b, 222)
        bnSwap(nullNum_02_a, nullNum_02_b)
        @Expect(bnGetWord(nullNum_02_a), 222)
        @Expect(bnGetWord(nullNum_02_b), 0)

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        var nullNum_03_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 333)
        bnSwap(nullNum_03_a, nullNum_03_b)
        @Expect(bnGetWord(nullNum_03_a), 0)
        @Expect(bnGetWord(nullNum_03_b), 333)

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        var nullNum_04_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 0)
        bnSetWord(nullNum_04_b, 1)
        bnSwap(nullNum_04_a, nullNum_04_b)
        @Expect(bnGetWord(nullNum_04_a), 1)
        @Expect(bnGetWord(nullNum_04_b), 0)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        var nullNum_05_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 100)
        bnSetWord(nullNum_05_b, 50)
        bnSwap(nullNum_05_a, nullNum_05_b)
        @Expect(bnGetWord(nullNum_05_a), 50)
        @Expect(bnGetWord(nullNum_05_b), 100)

        var nullNum_06_a: CPointer<BIGNUM> = bnNew()
        var nullNum_06_b: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_06_a, 543)
        bnSetWord(nullNum_06_b, 543)
        bnSwap(nullNum_06_a, nullNum_06_b)
        @Expect(bnGetWord(nullNum_06_a), 543)
        @Expect(bnGetWord(nullNum_06_b), 543)
    }
    
    // 验证: func bnNumBits(a: CPointer<BIGNUM>): Int32
    // 1.a为空  2.a为0  3.a为54321  4.18446744073709551615
    // 验证: func bnValueOne(): CPointer<BIGNUM>  
    @TestCase
    public func bignum_test_007():Unit{
        var nullNum_01_a: CPointer<BIGNUM> = bnNew()
        var resultNum_01: Int32 = bnNumBits(nullNum_01_a)
        @Expect(resultNum_01, 0)

        var nullNum_02_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_02_a, 0)
        var resultNum_02: Int32 = bnNumBits(nullNum_02_a)
        @Expect(resultNum_02, 0) // 2的0次方, 1位

        var nullNum_03_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_03_a, 54321) // 2的16次方是大于54321最小的位数, 2的15次方为32768-1
        var resultNum_03: Int32 = bnNumBits(nullNum_03_a)
        @Expect(resultNum_03, 16) // 如果是32767, 这个位数就是15

        var nullNum_04_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_04_a, 18446744073709551615) // 2的64次方
        var resultNum_04: Int32 = bnNumBits(nullNum_04_a)
        @Expect(resultNum_04, 64)

        var nullNum_05_a: CPointer<BIGNUM> = bnNew()
        bnSetWord(nullNum_05_a, 3) // 2的2次方
        var resultNum_05: Int32 = bnNumBits(nullNum_05_a)
        @Expect(resultNum_05, 2)

        var nullNum_05: CPointer<BIGNUM> = bnValueOne()
        @Expect(bnGetWord(nullNum_05), 1)
    }

    // 验证: func bnNumBitsWord(a: UInt64): Int32
    // 1.a为0  2.a为54321  3.18446744073709551615
    @TestCase
    public func bignum_test_008():Unit{
        @Expect(bnNumBitsWord(0), 0) // 2的0次方, 0位有效
        @Expect(bnNumBitsWord(7), 3) // 2的3次方, 3位有效
        @Expect(bnNumBitsWord(54321), 16) // 2的16次方, 16位有效
        @Expect(bnNumBitsWord(18446744073709551615), 64) // 2的64次方, 每一位都有效
    }
}