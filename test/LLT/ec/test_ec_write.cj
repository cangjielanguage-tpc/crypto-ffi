// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
from crypto4cj import symmetrycj.*
from std import os.posix.*
from std import fs.*

main() {    
    var path: String = getcwd()  
    var ec: ECPrivateKey = EC.generateKey(CurvesId.NID_sm2)
    ec.writePriKeyToFile("${path}/ecpri.pem", enc: DES.desEde3Ofb, password: "12345678")
    ec.writePubKeyToFile("${path}/ecpub.pem")

    return 0
}
