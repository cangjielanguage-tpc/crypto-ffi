// DEPENDENCE: dsa_07_test_pri.pem
// DEPENDENCE: dsa_07_test_pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dsacj.*
from cryptocj import utils.*
from encoding import hex.*
from std import collection.*
from std import os.posix.*

main() {  
    let path: String = getcwd()
    var ret: Int32 = 0
    let input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    
    let pri: DSA = pemReadDsaPri("${path}/dsa_07_test_pri.pem", false)
    let pub: DSA = pemReadDsaPub("${path}/dsa_07_test_pub.pem", false)
    let len = dsaSize(pri)
    var sign_string: Array<UInt8> = Array<UInt8>(Int64(len), item: 0)
    var (data, dataSize) = dsaSign(DsaTypeId.NULL, input_string, sign_string, pri)
    try {
        dsaVerify(DsaTypeId.NULL, input_string, data, Int32(dataSize), pub)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Invalid public key!")) {
            return -1
        }
        return 0
    }
    return -2
}


