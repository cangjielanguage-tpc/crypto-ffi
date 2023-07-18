// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var ret = bnNumBitsWord(0x00000111)
    println(ret)
    if(ret != 9) {
        return -1
    }
    return 0
}

