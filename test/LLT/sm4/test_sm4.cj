// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import sm4cj.*
from cryptocj import evpcj.*
from encoding import hex.*
from std import unittest.*
from std import unittest.testmacro.*

main() {   
    
    let testSm4 = TestSm4()
    testSm4.sm4Ecb() 
    testSm4.sm4Cbc() 
    testSm4.sm4Cfb128() 
    testSm4.sm4Ofb() 
    testSm4.sm4Ctr()
 
    return 0
}

@Test
public class TestSm4 {
    @TestCase
    public func sm4Ecb(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyutyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(SM4.sm4Ofb, input)
        let decryptData: Array<UInt8> = decrypt(SM4.sm4Ofb,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        println("加密后数据 ${encryptData}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func sm4Cbc(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(SM4.sm4Cbc, input)
        let decryptData: Array<UInt8> = decrypt(SM4.sm4Cbc,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func sm4Cfb128(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(SM4.sm4Cfb128, input)
        let decryptData: Array<UInt8> = decrypt(SM4.sm4Cfb128,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func sm4Ofb(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(SM4.sm4Ofb, input)
        let decryptData: Array<UInt8> = decrypt(SM4.sm4Ofb,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

    @TestCase
    public func sm4Ctr(): Unit {
        let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(SM4.sm4Ctr, input)
        let decryptData: Array<UInt8> = decrypt(SM4.sm4Ctr,encryptData)  
        println("加密后数据 hex：${toHexString(encryptData)}")
        @Assert(decryptData.toString(), input.toString())
    }

}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "0123456701234567".toUtf8Array()
    let iv: Array<UInt8> = "1234567812345678".toUtf8Array()
    return  SM4.encrypt(c, input, key, iv)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "0123456701234567".toUtf8Array()
    let iv: Array<UInt8> = "1234567812345678".toUtf8Array()
    return  SM4.decrypt(c, input, key, iv)   
}