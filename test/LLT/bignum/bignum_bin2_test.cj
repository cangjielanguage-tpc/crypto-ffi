// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var ret: CPointer<BIGNUM> = bnNew()
    let s: String = "123jfksbafklfbol"
    bnBin2bin(s, 3, ret)
    var res = bnGetWord(ret)
    println(res)
    if(res != 3224115) {
        return -1
    }
    return 0
}

