// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import symmetrycj.*
from crypto4cj import utils.*

main() {   
    let input: Array<UInt8> = "hellowolrtyhjhyu".toArray()   
    let key: Array<UInt8> = "012345670123456".toArray()
    let iv: Array<UInt8> = "1234567812345678".toArray() 
    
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

