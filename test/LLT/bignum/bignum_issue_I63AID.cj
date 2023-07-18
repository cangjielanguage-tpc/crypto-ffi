// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var nullNum_03: CPointer<BIGNUM> = bnNew()
    bnSetWord(nullNum_03, 100)
    bnClearFree(nullNum_03)
    println(bnGetWord(nullNum_03))
    bnSetWord(nullNum_03, 300)
    println(bnGetWord(nullNum_03))
    bnClearFree(nullNum_03)
    if(bnGetWord(nullNum_03) != 0) {
        return -1
    }
    return 0
}

