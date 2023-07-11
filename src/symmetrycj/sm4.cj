package symmetrycj

public class SM4 {

    public static let sm4Ecb: CIPHER = CIPHER(unsafe { EVP_sm4_ecb() })

    public static let sm4Cbc: CIPHER = CIPHER(unsafe { EVP_sm4_cbc() })

    public static let sm4Cfb128: CIPHER = CIPHER(unsafe { EVP_sm4_cfb128() })

    public static let sm4Ofb: CIPHER = CIPHER(unsafe { EVP_sm4_ofb() })

    public static let sm4Ctr: CIPHER = CIPHER(unsafe { EVP_sm4_ctr() })


    public static func encrypt(cipher: CIPHER, 
                        input: Array<UInt8>,
                        key: Array<UInt8>, 
                        iv: Array<UInt8>): Array<UInt8> {
        judgeKeyIvLenth(iv, key)
        var sm4_encrypt: EVP = EVP()
        sm4_encrypt.encryptInit(cipher, key, iv)      
        sm4_encrypt.setPadding(EVP_PADDING_PKCS7)
        sm4_encrypt.encryptUpdate(input)
        var encryptData: Array<UInt8> = sm4_encrypt.encryptFinal()
        sm4_encrypt.free() 
        return encryptData              
    }
    public static func decrypt(cipher: CIPHER, 
                        input: Array<UInt8>, 
                        key: Array<UInt8>, 
                        iv: Array<UInt8>): Array<UInt8>{
        judgeKeyIvLenth(iv, key)
        var sm4_decrypt: EVP = EVP()
        sm4_decrypt.decryptInit(cipher, key, iv)      
        sm4_decrypt.setPadding(EVP_PADDING_PKCS7)
        sm4_decrypt.decryptUpdate(input)
        var decryptData: Array<UInt8> = sm4_decrypt.decryptFinal()
        sm4_decrypt.free()  
        return decryptData              
    }
    
    static func judgeKeyIvLenth(iv: Array<UInt8>, key: Array<UInt8>): Unit {
        if(key.size != 16 || iv.size != 16) {
            throw CryptoException("Please enter an 16-byte key or iv")
        }
    }
}