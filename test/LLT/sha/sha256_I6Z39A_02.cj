// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import sha256cj.*

main() {   
    var md: Array<UInt8> = Array<UInt8>(SHA256_DIGEST_LENGTH, item: 0)
    var str: Array<UInt8> = "".toArray()
    var c = SHA256CTX()
    sha256Update(c, str)
    sha256Final(md, c)
    if(md.toString() != "[227, 176, 196, 66, 152, 252, 28, 20, 154, 251, 244, 200, 153, 111, 185, 36, 39, 174, 65, 228, 100, 155, 147, 76, 164, 149, 153, 27, 120, 82, 184, 85]") {
        return -1
    }
    return 0
}
