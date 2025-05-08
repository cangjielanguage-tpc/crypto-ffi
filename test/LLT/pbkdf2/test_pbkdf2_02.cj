// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.pbkdf2cj.*
import crypto_ffi.digestcj.*
import stdx.encoding.hex.*

main() {    
    let pass: Array<UInt8> = "hdsafajfkhafhakbfkafvbahfkahf".toArray()
    let salt: Array<UInt8> = "1234567812345678".toArray()
    let iter: Int32 = 2000
    let ret: Array<UInt8> = pbkdf2Hmac(pass, salt, iter, DigestType.sha384, 20)
    if(toHexString(ret) != "1c1b15bb8d40d17236bc2cc6e32c103214776ad8") {
        return -1
    }
    return 0
}

