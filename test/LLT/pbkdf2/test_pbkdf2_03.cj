// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import pbkdf2cj.*
from encoding import hex.*

main() {    
    let pass: Array<UInt8> = "".toArray()
    let salt: Array<UInt8> = "1234567812345678".toArray()
    let iter: Int32 = 1
    let ret: Array<UInt8> = pbkdf2HmacSha1(pass, salt, iter, 20)
    if(toHexString(ret) != "ab018d1fe50a6b6762da35b0df15b555aadbe406") {
        return -1
    }
    return 0
}
