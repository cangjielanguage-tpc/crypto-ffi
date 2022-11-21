// DEPENDENCE: dsa_02_test.txt
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dsacj.*
from std import fs.*
from std import os.posix.*

main() { 
    var ret: Int32 = 0
    var input_string: Array<UInt8> = Array<UInt8>()
    var path: String = getcwd()
    let pathname: String = "${path}/dsa_02_test.txt"
    var fs: File = File(pathname, Open(true, true))
    if (fs.canRead()) {
        input_string = fs.readToEnd()
        fs.close()   
    } else {
        println("open fail")
    }
    let dsa = dsaNew()
    dsaGenerateParameters(dsa, 1024)
    dsaGenerateKey(dsa)
    var len = dsaSize(dsa)
    var sign_string: Array<UInt8> = Array<UInt8>(Int64(len), item: 0)
    var sig_len: UInt32 = 0
    var (data, dataSize) = dsaSign(DsaTypeId.NULL, input_string, sign_string, dsa)
    ret = dsaVerify(DsaTypeId.NULL, input_string, data, Int32(dataSize), dsa)
    if(ret != 1) {
        return -1
    }
    return 0 
}


