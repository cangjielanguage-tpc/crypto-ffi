// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import crypto_ffi.hmaccj.*
import stdx.encoding.hex.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.Sha1
    var key: Array<UInt8> = "test1280".toArray()
    var data: Array<UInt8> = "0123456789ABCDEF".toArray()
    var md: Array<UInt8> = Array<UInt8>(20, repeat: 0)
 
    hmac(algorithm, key, data, md)

    if(toHexString(md) != "e665c280cf27dacd1f1b6b053cb307f32ee32fd0") {
        return -1
    }
    return 0
}

