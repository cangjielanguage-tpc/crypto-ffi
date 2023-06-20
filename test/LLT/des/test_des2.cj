// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import descj.*
from cryptocj import evpcj.*
from encoding import hex.*
from std import unittest.*
from std import unittest.testmacro.*

main() {   
    
    let testDes = TestDes2()
    testDes.desEde() 
    testDes.desEdeEcb() 
    testDes.desEdeCfb64() 
    testDes.desEdeOfb() 
    testDes.desEdeOfb() 
    testDes.desEdeCbc()
 
    return 0
}

@Test
public class TestDes2 {
    @TestCase
    public func desEde(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEde, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEde,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desEdeEcb(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEdeEcb, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEdeEcb,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desEdeCfb64(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEdeCfb64, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEdeCfb64,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desEdeOfb(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEdeOfb, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEdeOfb,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func desEdeCbc(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desEdeCbc, input)
        let decryptData: Array<UInt8> = decrypt(DES.desEdeCbc,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "0123456701234567".toUtf8Array()
    let iv: Array<UInt8> = "12345678".toUtf8Array()
    return  DES.encrypt(c, input, key, iv)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "0123456701234567".toUtf8Array()
    let iv: Array<UInt8> = "12345678".toUtf8Array()
    return  DES.decrypt(c, input, key, iv)   
}