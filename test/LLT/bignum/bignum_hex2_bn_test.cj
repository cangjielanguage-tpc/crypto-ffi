// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*
from std import format.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var str: String = "ddadass3"
    bnHex2bn(pBNa, str)
    var ret = bnGetWord(pBNa)
    //println(ret)
    if(ret != 907994) { // 此处是和 c测结果对比
        return -1
    }

    return 0
}

