import std.collection.*
import crypto4cj.aescj.*
import crypto4cj.utils.*

public func ecbEn(inside: Array<UInt8>, keys: Array<UInt8>):Array<UInt8>{
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), repeat: 0)

    aesSetEncryptKey(keys, 128, key)

    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesEcbEncrypt(data[i], outside, key, AES_ENCRYPT)
        res.appendAll(outside)
    }  
    return res.toArray()
}

public func ecbDe(inside: Array<UInt8>, keys: Array<UInt8>):Array<UInt8>{
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), repeat: 0)

    aesSetDecryptKey(keys, 128, key)

    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesEcbEncrypt(data[i], outside, key,AES_DECRYPT)
        res.appendAll(outside)
    }  
    return res.toArray()
}
public func ecbEnNokey(inside: Array<UInt8>, keys: Array<UInt8>):Array<UInt8>{
    println(keys)
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), repeat: 0)
    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesEcbEncrypt(data[i], outside,key, AES_ENCRYPT)
        res.appendAll(outside)
    }   
    return res.toArray()
}
public func ecbDeNoKey(inside: Array<UInt8>, keys: Array<UInt8>):Array<UInt8>{
    println(keys)
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), repeat: 0)
    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesEcbEncrypt(data[i], outside, key, AES_DECRYPT)
        res.appendAll(outside)
    }   
    return res.toArray()
}