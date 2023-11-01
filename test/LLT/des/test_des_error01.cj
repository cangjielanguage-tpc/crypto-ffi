// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import symmetrycj.*
from crypto4cj import utils.*

main() {   
    let input: Array<UInt8> = "hellowolrtyhjhyu".toArray()   
    let key: Array<UInt8> = "01234567".toArray()
    let iv: Array<UInt8> = "12345678".toArray() 
    
    try {
        DES.encrypt(DES.desEde3Cfb64, input, key, iv)  
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please enter an 24-byte key")) {
            return -1
        }
        return 0
    }
    return -2
}

