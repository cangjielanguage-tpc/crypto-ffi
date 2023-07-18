// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var a: CPointer<BIGNUM> = bnNew()
    bnSetWord(a, 67)
    var s: String = ""
    s = bnBn2hex(a)
    //println(s)
    if(s != "43") {
        return -1
    }
    return 0
}

