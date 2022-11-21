// DEPENDENCE: dsa_05_test_pri.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dsacj.*
from cryptocj import utils.*
from std import collection.*
from std import os.posix.*

main() {  
    var path: String = getcwd()
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    
    try {
        let dsaSin: DSASIG = dsaDoSign(input_string, "${path}/dsa_05_test_pri.pem", false)
    }catch(e: CryptoException) {
        if(!e.toString().contains("Invalid dsa private key file!")) {
            return -1
        }
        return 0
    }
    return -2 
}


