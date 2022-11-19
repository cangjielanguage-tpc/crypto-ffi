// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dsacj.*
from std import os.posix.*

main() {  
    var path: String = getcwd()
    var ret: Int32 = 0
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    let dsa = dsaNew()
    dsaGenerateParameters(dsa, 1024)
    dsaGenerateKey(dsa)
    pemWriteDsaPara("${path}/dsaParams.pem", dsa, false)
    pemWriteDsaPri("${path}/dsaPri.pem", dsa, true)
    pemWriteDsaPub("${path}/dsaPub.pem", dsa, false)
    var len = dsaSize(dsa)

    var sign_string: Array<UInt8> = Array<UInt8>(Int64(len), item: 0)
    var sig_len: UInt32 = 0
    var (data, dataSize) = dsaSign(DsaTypeId.NID_sha1, input_string, sign_string, dsa)
    ret = dsaVerify(DsaTypeId.NID_sha1, input_string, data, Int32(dataSize), dsa)
    dsaFree(dsa)
    if(ret != 1) {
        return -1
    }
    return 0 
}


