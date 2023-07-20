// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import rsacj.*
from std import collection.*

main() {    
    let pri: Array<UInt8> =[
        48, 130, 2, 92, 2, 1, 0, 2, 129, 129, 0, 218, 135, 227, 194, 105, 61, 238, 229, 
        234, 42, 72, 144, 42, 250, 38, 137, 107, 132, 38, 111, 123, 19, 214, 35, 166, 15,
        82, 1, 93, 178, 157, 20, 189, 227, 165, 125, 207, 4, 88, 78, 162, 244, 165, 174,
        58, 66, 104, 218, 114, 253, 109, 148, 22, 91, 169, 128, 236, 149, 176, 92, 33, 
        156, 139, 135, 246, 245, 97, 102, 202, 77, 105, 31, 122, 116, 225, 208, 37, 178,
        3, 43, 37, 205, 18, 13, 100, 8, 174, 108, 7, 41, 199, 229, 147, 13, 178, 196, 
        8, 65, 106, 10, 183, 90, 244, 251, 220, 186, 169, 120, 28, 24, 246, 110, 142, 
        105, 46, 98, 32, 17, 129, 145, 210, 65, 249, 227, 33, 2, 27, 185, 2, 1, 3, 2, 
        129, 129, 0, 145, 175, 237, 44, 70, 41, 73, 238, 156, 28, 48, 96, 28, 166, 196,
        91, 157, 2, 196, 74, 82, 13, 57, 109, 25, 95, 140, 0, 233, 33, 190, 13, 211, 
        237, 24, 254, 138, 2, 229, 137, 193, 248, 110, 116, 38, 214, 240, 145, 161, 254, 
        73, 13, 100, 61, 27, 171, 72, 99, 202, 232, 22, 104, 93, 4, 19, 180, 157, 18, 
        228, 155, 153, 225, 246, 60, 235, 75, 187, 2, 2, 255, 115, 128, 28, 79, 78, 97, 
        199, 118, 59, 147, 156, 179, 156, 247, 100, 58, 113, 150, 54, 241, 47, 87, 167, 
        234, 125, 167, 98, 196, 209, 93, 194, 226, 158, 219, 159, 154, 222, 102, 166, 
        15, 188, 165, 153, 231, 45, 45, 87, 163, 2, 65, 0, 245, 208, 73, 78, 10, 130, 
        179, 5, 235, 9, 16, 72, 29, 166, 20, 75, 47, 253, 159, 231, 159, 246, 28, 211, 
        225, 230, 35, 170, 47, 140, 56, 61, 32, 74, 122, 254, 129, 73, 180, 45, 166, 
        58, 224, 146, 11, 234, 172, 64, 116, 30, 137, 139, 220, 147, 150, 131, 11, 55, 
        129, 90, 133, 8, 122, 127, 2, 65, 0, 227, 150, 44, 124, 104, 225, 79, 70, 158, 
        16, 112, 150, 111, 136, 234, 96, 200, 143, 71, 174, 206, 127, 230, 102, 203, 
        230, 57, 45, 248, 14, 100, 47, 61, 149, 156, 162, 111, 13, 196, 238, 122, 4, 
        180, 190, 214, 33, 165, 218, 44, 1, 53, 109, 245, 227, 241, 247, 44, 18, 17, 
        173, 216, 53, 157, 199, 2, 65, 0, 163, 224, 48, 222, 177, 172, 119, 89, 71, 
        91, 96, 48, 19, 196, 13, 135, 117, 83, 191, 239, 191, 249, 104, 141, 65, 68, 
        23, 198, 202, 93, 122, 211, 106, 220, 81, 255, 0, 219, 205, 115, 196, 39, 64, 
        97, 93, 71, 29, 128, 77, 105, 177, 7, 232, 98, 100, 87, 92, 207, 171, 145, 174, 
        5, 166, 255, 2, 65, 0, 151, 185, 114, 253, 155, 64, 223, 132, 105, 96, 75, 14, 
        245, 5, 241, 149, 219, 10, 47, 201, 222, 255, 238, 239, 50, 153, 123, 115, 250, 
        180, 66, 202, 41, 14, 104, 108, 74, 9, 45, 244, 81, 88, 120, 127, 57, 107, 195, 
        230, 200, 0, 206, 73, 78, 151, 246, 164, 200, 12, 11, 201, 58, 206, 105, 47, 2, 
        64, 32, 24, 155, 16, 110, 103, 52, 8, 123, 44, 18, 132, 54, 25, 9, 146, 15, 185, 
        184, 118, 107, 124, 196, 24, 212, 51, 32, 166, 34, 207, 174, 172, 186, 221, 2, 
        120, 97, 18, 178, 75, 8, 195, 250, 60, 252, 152, 100, 136, 131, 145, 157, 197, 
        50, 152, 241, 65, 93, 124, 235, 239, 241, 122, 91, 114]

    let pub: Array<UInt8> = [
        48, 129, 135, 2, 129, 129, 0, 218, 135, 227, 194, 105, 61, 238, 229, 234,
        42, 72, 144, 42, 250, 38, 137, 107, 132, 38, 111, 123, 19, 214, 35, 166, 
        15, 82, 1, 93, 178, 157, 20, 189, 227, 165, 125, 207, 4, 88, 78, 162, 244,
        165, 174, 58, 66, 104, 218, 114, 253, 109, 148, 22, 91, 169, 128, 236, 149, 
        176, 92, 33, 156, 139, 135, 246, 245, 97, 102, 202, 77, 105, 31, 122, 116, 
        225, 208, 37, 178, 3, 43, 37, 205, 18, 13, 100, 8, 174, 108, 7, 41, 199, 
        229, 147, 13, 178, 196, 8, 65, 106, 10, 183, 90, 244, 251, 220, 186, 169,
        120, 28, 24, 246, 110, 142, 105, 46, 98, 32, 17, 129, 145, 210, 65, 249, 
        227, 33, 2, 27, 185, 2, 1, 3
    ]
    var prik: RSAPrivateKey = RSA.setPrivateKey(pri)
    var pubk: RSAPublicKey = RSA.setPublicKey(pub)
    let datas: Array<UInt8> = """
    The EVP interface supports the ability to perform authenticated encryption and decryption, 
    as well as the option to attach unencrypted, associated data to the message. 
    Such Authenticated-Encryption with Associated-Data (AEAD) schemes provide confidentiality by encrypting the data, 
    and also provide authenticity assurances by creating a MAC tag over the encrypted data. 
    The MAC tag will ensure the data is not accidentally altered or maliciously tampered during transmission and storage.
    """.toUtf8Array()

    diffPadding(datas, prik, pubk, RSA_PKCS1_PADDING)
    diffPadding(datas, prik, pubk, RSA_PKCS1_OAEP_PADDING)
    diffPadding(datas, prik, pubk, RSA_NO_PADDING)

    return 0
}


func diffPadding(datas: Array<UInt8>, prik: RSAPrivateKey, pubk: RSAPublicKey, padding: PADDING): Int32 {
    let encryptDatas: Array<UInt8> = pubKeyEncrypt(datas, pubk, padding)
    // println("原数据：${datas}")
    // println("原数据长度：${datas.size}")
    // println("加密后数据：${encryptDatas}")
    // println("加密后数据长度：${encryptDatas.size}")

    let decryptDatas: Array<UInt8> = priKeyDecrypt(encryptDatas, prik, padding)
    // println("解密后数据：${decryptDatas}")
    // println("解密后数据长度：${decryptDatas.size}")
    if(datas != decryptDatas) {
        return -1
    }
    return 0
}

// 数据量大，需要进行分段加解密
//公钥加密
func pubKeyEncrypt(datas: Array<UInt8>, pubk: RSAPublicKey, padding: PADDING): Array<UInt8> {
    let result: ArrayList<UInt8> = ArrayList<UInt8>()
    var pos: Int64 = 0
    let len: Int32 = pubk.getSize() // 获取RSA单次可以处理的数据的最大长度
    let block_len = padding.getFlen(len)   // 单次加密数据的最大长度   
    var sub_str: Array<UInt8>
    while(pos < datas.size) {
        if (pos + Int64(block_len) > datas.size) {
            sub_str = datas.slice(pos, datas.size - pos)
        } else {
            sub_str = datas.slice(pos, Int64(block_len))
        } 
        result.appendAll(RSA.publicKeyEncrypt(sub_str, padding, pubk))
        pos += Int64(block_len)
    }

    return result.toArray()
}

func priKeyDecrypt(datas: Array<UInt8>, prik: RSAPrivateKey, padding: PADDING): Array<UInt8> {
    let result: ArrayList<UInt8> = ArrayList<UInt8>()
    var pos: Int64 = 0
    let len: Int32 = prik.getSize() // 获取RSA单次可以处理的数据的最大长度,由于加密后长度始终为len的倍数
    var sub_str: Array<UInt8>
    while(pos < datas.size) {
        sub_str = datas.slice(pos, Int64(len))
        result.appendAll(RSA.privateKeyDecrypt(sub_str, padding, prik))
        pos += Int64(len)
    }
      
    return result.toArray()

}