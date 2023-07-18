// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 10)
    var res = bnIsWord(pBNa, 20)
    println(res)
    bnFree(pBNa)
    if(!res) {
        return 0
    }
    return -1
}

