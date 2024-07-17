// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto4cj.dsacj.*
import crypto4cj.utils.*
import std.os.posix.*

main() {  
    var dsa: DSA = dsaNew()

    try {
        pemWriteDsaPara("", dsa)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please set the dsa key parameters first!")) {
            return -1
        }
        return 0
    }
    return -2
}


