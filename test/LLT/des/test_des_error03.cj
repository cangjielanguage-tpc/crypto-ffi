// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.symmetrycj.*
import crypto4cj.utils.*

main() {   
    let input: Array<UInt8> = "hellowolrtyhjhyu".toArray()   
    let key: Array<UInt8> = "01234567dad".toArray()
    let iv: Array<UInt8> = "12345678".toArray() 
    
    try {
        DES.encrypt(DES.desCfb1, input, key, iv)  
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please enter an 8-byte key")) {
            return -1
        }
        return 0
    }
    return -2
}

