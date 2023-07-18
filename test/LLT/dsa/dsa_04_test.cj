// DEPENDENCE: dsa_04_test_pri.pem
// DEPENDENCE: dsa_04_test_pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import dsacj.*
from std import os.posix.*

main() {  
    var ret: Int32 = 0
    var path: String = getcwd()
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    let dsaSin: DSASIG = dsaDoSign(input_string, "${path}/dsa_04_test_pri.pem", false)
    ret = dsaDoVerify(input_string, dsaSin, "${path}/dsa_04_test_pub.pem", true)
    if(ret != 1) {
        return -1
    }
    return 0 

}


