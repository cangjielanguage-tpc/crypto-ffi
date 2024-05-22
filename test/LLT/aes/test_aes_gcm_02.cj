// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import symmetrycj.*
from std import unittest.*
from std import unittest.testmacro.*

main() {   
    let testAes = TestAes()
    testAes.aes128GcmTest() 
    return 0
}

@Test
public class TestAes {
    @TestCase
    public func aes128GcmTest(): Unit {
        let input: Array<UInt8> = [115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97,34]   
        let encryptData: Array<UInt8> = encrypt(AES.aes256gcm, input)
        let decryptData: Array<UInt8> = decrypt(AES.aes256gcm,encryptData)  
        // println("原数据： ${encryptData}")
        // println("加密后数据： ${encryptData}")
        // println("解密后数据： ${decryptData}")
        @Assert(decryptData, input)
    }
}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "12345678123456781234567812345678".toArray()
    let iv: Array<UInt8> = "0000000000000000".toArray()
    return  AES.encrypt(c, input, key,iv:iv)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
  let key: Array<UInt8> = "12345678123456781234567812345678".toArray()
    let iv: Array<UInt8> = "0000000000000000".toArray()
    return  AES.decrypt(c, input, key,iv:iv)   
}