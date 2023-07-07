// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import sm4cj.*
from cryptocj import evpcj.*
from cryptocj import utils.*

main() {   
    let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()   
    let key: Array<UInt8> = "012345670123456".toUtf8Array()
    let iv: Array<UInt8> = "1234567812345678".toUtf8Array() 
    
    try {
        SM4.encrypt(SM4.sm4Ofb, input, key, iv)  
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please enter an 16-byte key")) {
            return -1
        }
        return 0
    }
    return -2
}

