// DEPENDENCE: rsa_oauth4cj_I74DM1_issue.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import rsacj.*
from cryptocj import sha1cj.*
from cryptocj import utils.*
from std import os.posix.*

main() {
    var path: String = getcwd()
    var path_01_pri = "${path}/rsa_oauth4cj_I74DM1_issue.pem"
    try {
        pemReadRsaPri(path_01_pri, false)
    }catch(e: Exception) {
        if(!e.toString().contains("Please check the key")) {
            return -1
        }
        return 0
    }
    return -2
}