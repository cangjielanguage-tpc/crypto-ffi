// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import hmaccj.*
from encoding import hex.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.Sha512
    var key: Array<UInt8> = "test1280".toUtf8Array()
    var data: Array<UInt8> = "0123456789ABCDEF".toUtf8Array()
    var md: Array<UInt8> = Array<UInt8>(64, item: 0)
   
    hmac(algorithm, key, data, md)

    if(toHexString(md) != "44f986af4ca102bfa133e7135994173e120399078e4fdbf2363c4ac975cc3ff67cbe235c7e3667a6120827118dc3ac8e54c949d7f6fdacc704cdf86b1c13a530") {
        return -1
    }
    return 0
}

