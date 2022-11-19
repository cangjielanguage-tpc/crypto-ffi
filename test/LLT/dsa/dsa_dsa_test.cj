// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dsacj.*

main() {  
    var dsa: DSA  = DSA ()
    if(dsa.getDsa() != 0) {
        return -1
    }
    return 0 
}


