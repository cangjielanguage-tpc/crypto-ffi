// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dhcj.*
from cryptocj import bignumcj.*
from encoding import base64.*
main() {  
    let d1: DH = DH()

    if(d1.getDh()!= 0) {
        return -1
    }
    return 0 
}


