
public func setEncryptKeyAes(key:AESKEY,keyStr:String,bit:Int32):Unit{
    var keys=keyStr.toUtf8Array()
    aesSetEncryptKey(keys, bit, key)
}
public func setDecryptKeyAes(key:AESKEY,keyStr:String,bit:Int32):Unit{
    var keys=keyStr.toUtf8Array()
    aesSetDecryptKey(keys, bit, key)
}
public func cbcEn(key:AESKEY,inside: String, ivec: String,expStr:String):Int64{
    var indata=inside.toUtf8Array()
    var iv=ivec.toUtf8Array()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    var data: ArrayList<Array<UInt8>> = arrayTo2Array(indata, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesCbcEncrypt(data[i], outside, key, iv, AES_ENCRYPT)
        res.appendAll(outside)
    }
    var result=toBase64String(res.toArray())
    if(result!=expStr){
        return 1
    }
    return 0
}
public func cbcDe(key:AESKEY,inside: String, ivec: String,expStr:String):Int64{
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    var indata=fromBase64String(inside).getOrThrow()
    var data: ArrayList<Array<UInt8>> = arrayTo2Array(indata, Int64(AES_BLOCK_SIZE))
    var iv=ivec.toUtf8Array()
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesCbcEncrypt(data[i], outside, key, iv, AES_DECRYPT)
        res.appendAll(outside)
    }
    var result=String.fromUtf8(res.toArray())
    if(result!=expStr){
        return 1
    }
    return 0
}

public func ecbEn(key:AESKEY,inside: String, expStr:String):Int64{
    var indata=inside.toUtf8Array()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    var data: ArrayList<Array<UInt8>> = arrayTo2Array(indata, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesEcbEncrypt(data[i], outside, key,AES_ENCRYPT)
        res.appendAll(outside)
    }
    var result=toBase64String(res.toArray())
    if(result!=expStr){
        return 1
    }
    return 0
}
public func ecbDe(key:AESKEY,inside: String,expStr:String):Int64{
    var indata=fromBase64String(inside).getOrThrow()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    var data: ArrayList<Array<UInt8>> = arrayTo2Array(indata, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesEcbEncrypt(data[i], outside, key, AES_DECRYPT)
        res.appendAll(outside)
    }
    var result=String.fromUtf8(res.toArray())
    if(result!=expStr){
        return 1
    }
    return 0
}