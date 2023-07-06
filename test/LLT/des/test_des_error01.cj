// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import descj.*
from cryptocj import evpcj.*
from cryptocj import utils.*

main() {   
    let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()   
    let key: Array<UInt8> = "01234567".toUtf8Array()
    let iv: Array<UInt8> = "12345678".toUtf8Array() 
    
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

