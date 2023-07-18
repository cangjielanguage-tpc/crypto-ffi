// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import rc2cj.*
from crypto4cj import utils.*
from encoding import base64.*
from encoding import hex.*
from std import collection.*
from std import math.*

main() {    
    var rc2key = RC2KEY()
    var keys: String = ""
    try {
        rc2SetKey(rc2key, keys.toUtf8Array(), 0)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}
