// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import descj.*
from cryptocj import evpcj.*
from encoding import hex.*
from std import unittest.*
from std import unittest.testmacro.*

main() {   
    
    let testDes = TestDes()
    testDes.desEcb() 
    testDes.desCbc() 
    testDes.desCfb64() 
    testDes.desCfb1() 
    testDes.desCfb8() 
    testDes.desOfb()
 
    return 0
}

@Test
public class TestDes {
    @TestCase
    public func desEcb(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEcb, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEcb,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desCbc(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desCbc, input)
        let decryptData: Array<UInt8> = decrypt(DES.desCbc,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desCfb64(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desCfb64, input)
        let decryptData: Array<UInt8> = decrypt(DES.desCfb64,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desCfb1(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desCfb1, input)
        let decryptData: Array<UInt8> = decrypt(DES.desCfb1,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desCfb8(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desCfb8, input)
        let decryptData: Array<UInt8> = decrypt(DES.desCfb8,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desOfb(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desOfb, input)
        let decryptData: Array<UInt8> = decrypt(DES.desOfb,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "01234567".toUtf8Array()
    let iv: Array<UInt8> = "12345678".toUtf8Array()
    return  DES.encrypt(c, input, key, iv)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "01234567".toUtf8Array()
    let iv: Array<UInt8> = "12345678".toUtf8Array()
    return  DES.decrypt(c, input, key, iv)   
}