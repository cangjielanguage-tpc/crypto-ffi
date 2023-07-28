// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import symmetrycj.*
from encoding import hex.*
from std import unittest.*
from std import unittest.testmacro.*

main() {   
    
    let testDes = TestDes()
    testDes.destest() 
 
    return 0
}

@Test
public class TestDes {
    @TestCase
    public func destest(): Unit {
        let input: Array<UInt8> = [114,53,10,88,179,26,160,67,6,253,82,63,231,226,218,75,203,94,141,54,2,1,202,254,37,233,92,179,32,117,232,129,132,13,7,69,76,3,119,224,217,26,234,70,174,84,158,161,0,213,186,47,180,213,177,207,244,77,189,117,132,165,194,123]
        let decryptData: Array<UInt8> = decrypt(DES.desCbc,input) 
        let data: Array<UInt8> = [48, 62, 4, 17, 128, 0, 31, 136, 128, 132, 64, 238, 111, 8, 58, 124, 99, 0, 0, 0, 0, 4, 0, 162, 39, 2, 4, 22, 132, 207, 193, 2, 1, 0, 2, 1, 0, 48, 25, 48, 23, 6, 8, 43, 6, 1, 2, 1, 1, 5, 0, 4, 11, 110, 101, 119, 95, 69, 117, 108, 101, 114, 79, 83]
        // println("原数据：${input}")
        // println("解密后数据 ${decryptData.size} ")
        // println("解密后数据 ${decryptData} ")
        @Assert(decryptData, data)
    }

}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = [103,20,23,84,123,23,180,151]
    let iv: Array<UInt8> = [234,38,160,132,227,32,4,175]
    return  DES.decrypt(c, input, key, iv, padding:0)   
}