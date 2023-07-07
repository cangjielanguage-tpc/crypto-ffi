package sm4cj
from cryptocj import evpcj.*
from cryptocj import utils.*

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
        var evp_encrypt: EVP = EVP()
        var encryptData: Array<UInt8> = evp_encrypt.encrypt(cipher, input, key, iv)
        return encryptData              
    }
    public static func decrypt(cipher: CIPHER, 
                        input: Array<UInt8>, 
                        key: Array<UInt8>, 
                        iv: Array<UInt8>): Array<UInt8>{
        judgeKeyIvLenth(iv, key)
        var evp_decrypt: EVP = EVP()
        var decryptData: Array<UInt8> = evp_decrypt.decrypt(cipher, input, key, iv)  
        return decryptData              
    }
    
    static func judgeKeyIvLenth(iv: Array<UInt8>, key: Array<UInt8>): Unit {
        if(key.size != 16 || iv.size != 16) {
            throw CryptoException("Please enter an 16-byte key or iv")
        }
    }
}