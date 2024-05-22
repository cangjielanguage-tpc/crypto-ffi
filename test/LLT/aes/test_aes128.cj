// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import symmetrycj.*
from std import unittest.*
from std import unittest.testmacro.*

main() {   
    let testAes = TestAes()
    testAes.aes128EcbTest() 
    testAes.aes128CbcTest() 
    testAes.aes128Cfb1Test() 
    testAes.aes128Cfb8Test() 
    testAes.aes128Cfb128Test() 
    return 0
}

@Test
public class TestAes {
    @TestCase
    public func aes128EcbTest(): Unit {
        let input: Array<UInt8> = [115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97,1]   
        let encryptData: Array<UInt8> = encrypt(AES.aes128Ecb, input)
        let decryptData: Array<UInt8> = decrypt(AES.aes128Ecb,encryptData)  
        // println("原数据： ${encryptData}")
        // println("加密后数据： ${encryptData}")
        // println("解密后数据： ${decryptData}")
        @Assert(decryptData, input)
    }
    @TestCase
    public func aes128CbcTest(): Unit {
        let input: Array<UInt8> = [115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97,1]   
        let encryptData: Array<UInt8> = encrypt(AES.aes128Cbc, input)
        let decryptData: Array<UInt8> = decrypt(AES.aes128Cbc,encryptData)  
        // println("原数据： ${encryptData}")
        // println("加密后数据： ${encryptData}")
        // println("解密后数据： ${decryptData}")
        @Assert(decryptData, input)
    }
    @TestCase
    public func aes128Cfb1Test(): Unit {
        let input: Array<UInt8> = [115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97,1]   
        let encryptData: Array<UInt8> = encrypt(AES.aes128Cfb1, input)
        let decryptData: Array<UInt8> = decrypt(AES.aes128Cfb1,encryptData)  
        // println("原数据： ${encryptData}")
        // println("加密后数据： ${encryptData}")
        // println("解密后数据： ${decryptData}")
        @Assert(decryptData, input)
    }
    
    @TestCase
    public func aes128Cfb8Test(): Unit {
        let input: Array<UInt8> = [115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97,1]   
        let encryptData: Array<UInt8> = encrypt(AES.aes128Cfb8, input)
        let decryptData: Array<UInt8> = decrypt(AES.aes128Cfb8,encryptData)  
        // println("原数据： ${encryptData}")
        // println("加密后数据： ${encryptData}")
        // println("解密后数据： ${decryptData}")
        @Assert(decryptData, input)
    }
    @TestCase
    public func aes128Cfb128Test(): Unit {
        let input: Array<UInt8> = [115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97,1]   
        let encryptData: Array<UInt8> = encrypt(AES.aes128Cfb128, input)
        let decryptData: Array<UInt8> = decrypt(AES.aes128Cfb128,encryptData)  
        // println("原数据： ${encryptData}")
        // println("加密后数据： ${encryptData}")
        // println("解密后数据： ${decryptData}")
        @Assert(decryptData, input)
    }

}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "1234567812345678".toArray()
    let iv: Array<UInt8> = "0000000000000000".toArray()
    return  AES.encrypt(c, input, key,iv:iv)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
   let key: Array<UInt8> = "1234567812345678".toArray()
    let iv: Array<UInt8> = "0000000000000000".toArray()
    return  AES.decrypt(c, input, key,iv:iv)   
}