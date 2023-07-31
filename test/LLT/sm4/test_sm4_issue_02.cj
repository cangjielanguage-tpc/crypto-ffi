// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import symmetrycj.*
from encoding import hex.*
from std import unittest.*
from std import unittest.testmacro.*

main() {   
    
    let testSm4 = TestSm4()
    testSm4.sm4Ecb() 
 
    return 0
}

@Test
public class TestSm4 {
    @TestCase
    public func sm4Ecb(): Unit {
        let input: Array<UInt8> = "hello world".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(SM4.sm4Ecb, input)
        let decryptData: Array<UInt8> = decrypt(SM4.sm4Ecb,encryptData)  
        println("原数据：${input}")
        println("加密后数据 hex：${toHexString(encryptData)}")
        println("加密后数据 ${encryptData}")
        println("解密后数据 ${ decryptData} ")
        @Assert(decryptData.toString(), input.toString())
    }

}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "0000000000000000".toUtf8Array()
    let iv: Array<UInt8> = "0000000000000000".toUtf8Array()
    return  SM4.encrypt(c, input, key, iv, padding: EVP_PADDING_ISO7816_4)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "0000000000000000".toUtf8Array()
    let iv: Array<UInt8> = "0000000000000000".toUtf8Array()
    return  SM4.decrypt(c, input, key, iv, padding: EVP_PADDING_ISO7816_4)   
}