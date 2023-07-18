// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import dhcj.*
from crypto4cj import utils.*
from std import os.posix.*

main() {  
    var path: String = getcwd()
    let d1: DH = dhNew()
    /* 生成d1 的密钥参数*/
    dhGenerateParameters(d1, 512, DHGENERATOR.DH_GENERATOR_2)
    
    try {
        pemWriteDHparams("", d1)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Please set the file path.")) {
            return -1
        }
        return 0
    }
    
    return -2
    return 0 
}


