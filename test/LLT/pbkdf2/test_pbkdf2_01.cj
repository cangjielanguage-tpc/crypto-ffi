// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.pbkdf2cj.*
import stdx.encoding.hex.*

main() {    
    let pass: Array<UInt8> = "hdsafajfkhafhakbfkafvbahfkahf".toArray()
    let salt: Array<UInt8> = "1234567812345678".toArray()
    let iter: Int32 = 2000
    let ret: Array<UInt8> = pbkdf2HmacSha1(pass, salt, iter, 20)
    if(toHexString(ret) != "233b4f88d8b638928080984e6a2463739da28c2f") {
        return -1
    }
    return 0
}
