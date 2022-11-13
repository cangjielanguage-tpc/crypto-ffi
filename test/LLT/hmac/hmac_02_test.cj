// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import hmaccj.*
from encoding import hex.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.SHA1
    var key: Array<UInt8> = "test1280".toUtf8Array()
    var data: Array<UInt8> = "0123456789ABCDEF".toUtf8Array()
    var md: Array<UInt8> = Array<UInt8>(20, item: 0)
 
    hmac(algorithm, key, data, md)

    if(toHexString(md) != "e665c280cf27dacd1f1b6b053cb307f32ee32fd0") {
        return -1
    }
    return 0
}

