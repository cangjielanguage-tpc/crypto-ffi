// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

main() { 
    var keys: Array<UInt8> = "1234567812345678".toUtf8Array()  
    var inside: Array<UInt8> = "123dkahdsdfghjkl".toUtf8Array()
    var iv: Array<UInt8> = "123dkahd".toUtf8Array()
    var key = AESKEY()
    aesSetEncryptKey(keys, 128, key)

    var outsideWrap: Array<UInt8> = Array<UInt8>(inside.size + 8, item: 0)
    aesWrapEncrypt(key, iv, outsideWrap, inside)
    println(toBase64String(outsideWrap))
    if(toBase64String(outsideWrap) != "bJJBE9S212fdrJB/2uZym+9N5+wREBR1") {
        return -1
    }
    
    aesSetDecryptKey(keys, 128, key)
    var outsideunWrap: Array<UInt8> = Array<UInt8>(outsideWrap.size - 8, item: 0)
    aesUnWrapEncrypt(key, iv, outsideunWrap, outsideWrap)
    println(String.fromUtf8(outsideunWrap))
    if(String.fromUtf8(outsideunWrap) != "123dkahdsdfghjkl" ) {
        return -1
    }
    return 0
}
