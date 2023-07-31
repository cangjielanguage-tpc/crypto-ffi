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
        let input: Array<UInt8> = "hellod world".toUtf8Array()    
        let encryptData: Array<UInt8> = encrypt(DES.desCbc, input)
        let decryptData: Array<UInt8> = decrypt(DES.desCbc,encryptData)  
        println("原数据：${input}")
        println("加密后数据 hex：${toHexString(encryptData)}")
        println("加密后数据 ${encryptData}")
        println("解密后数据 ${ decryptData} ")
        @Assert(decryptData.toString(), input.toString())
    }

}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "00000000".toUtf8Array()
    let iv: Array<UInt8> = "00000000".toUtf8Array()
    return  DES.encrypt(c, input, key, iv, padding: EVP_PADDING_ISO7816_4)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "00000000".toUtf8Array()
    let iv: Array<UInt8> = "00000000".toUtf8Array()
    return  DES.decrypt(c, input, key, iv, padding: EVP_PADDING_ISO7816_4)   
}