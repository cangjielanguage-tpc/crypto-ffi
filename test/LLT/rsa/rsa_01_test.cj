// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from cryptocj import bignumcj.*
from cryptocj import utils.*
from encoding import hex.*
from std import collection.*
from std import unicode.*

main() {
    var r: RSA = RSA()
    r = rsaNew()
    var bit: Int32 = 512

    let ret = rsaGenerateKey(r, bit) 
    if (ret == 0) {
        return -1
    }
    if (rsaCheckKey(r) != 1) {
        return -1
    }

    rsaFree(r)
    println("Test Ok!")

    return 0
}