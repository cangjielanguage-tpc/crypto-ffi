// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import descj.*
from cryptocj import evpcj.*
from encoding import hex.*
from std import unittest.*
from std import unittest.testmacro.*

main() {   
    
    let testDes = TestDes3()
    testDes.desEde3() 
    testDes.desEde3Ecb() 
    testDes.desEde3Cfb64() 
    testDes.desEde3Cfb1() 
    testDes.desEde3Cfb8() 
    testDes.desEde3Ofb()
    testDes.desEde3Ccbc()
    testDes.desxCbc()
 
    return 0
}

@Test
public class TestDes3 {
    @TestCase
    public func desEde3(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEde3, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEde3,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desEde3Ecb(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEde3Ecb, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEde3Ecb,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desEde3Cfb64(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEde3Cfb64, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEde3Cfb64,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desEde3Cfb1(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEde3Cfb1, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEde3Cfb1,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desEde3Cfb8(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEde3Cfb8, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEde3Cfb8,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desEde3Ofb(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEde3Ofb, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEde3Ofb,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desEde3Ccbc(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEde3Ccbc, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEde3Ccbc,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desxCbc(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desxCbc, input)
        let decryptData: Array<UInt8> = decrypt(DES.desxCbc,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "012345670123456701234567".toUtf8Array()
    let iv: Array<UInt8> = "12345678".toUtf8Array()
    return  DES.encrypt(c, input, key, iv)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "012345670123456701234567".toUtf8Array()
    let iv: Array<UInt8> = "12345678".toUtf8Array()
    return  DES.decrypt(c, input, key, iv)   
}