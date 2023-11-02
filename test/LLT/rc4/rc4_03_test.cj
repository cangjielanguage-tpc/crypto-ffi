// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import rc4cj.*
from encoding import base64.*
from std import collection.*
from std import math.*

main() {    
    var keys: Array<UInt8> = "1234567891111111".toArray()
    var indata: Array<UInt8> = "".toArray()
    var indataLen: Int32 = Int32(indata.size)
    var outdata: Array<UInt8> = Array<UInt8>(Int64(indataLen) , item: 0)
    var key = RC4KEY()
    rc4SetKey(key, keys)
    try {
        rc4(key, indata, outdata)
    }catch(e: Exception) {
        println(e.toString())
        return 0
    }
    return -1
}

