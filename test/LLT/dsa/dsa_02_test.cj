// DEPENDENCE: dsa_02_test.txt
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.dsacj.*
import std.fs.*
import std.process.*

main() { 
    var ret: Int32 = 0
    var input_string: Array<UInt8> = Array<UInt8>()
    var path: String = Process.current.workingDirectory.toString()
    let pathname: String = "${path}/dsa_02_test.txt"
    input_string = File.readFrom(pathname)
    let dsa = dsaNew()
    dsaGenerateParameters(dsa, 1024)
    dsaGenerateKey(dsa)
    var sign_string: SINCALLOC  = SINCALLOC(dsa)
    var res: SINSTR = dsaSign(DsaTypeId.NULL, input_string, sign_string, dsa)
    ret = dsaVerify(DsaTypeId.NULL, input_string, res, dsa)
    if(ret != 1) {
        return -1
    }
    return 0 
}


