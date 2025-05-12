// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dhcj.*
import crypto_ffi.utils.*
import std.process.*

main() {  
    var path: String = Process.current.workingDirectory.toString()
    let d1: DH = dhNew()
    /* 生成d1 的密钥参数*/
    dhGenerateParameters(d1, 512, DHGENERATOR.DH_GENERATOR_2)
    
    try {
        pemWriteDHparams("${path}/dhParam.txt", d1)
    }catch(e: CryptoException) {
        if(!e.toString().contains("The end of the file name is .pem")) {
            return -1
        }
        return 0
    }
    
    return -2
}


