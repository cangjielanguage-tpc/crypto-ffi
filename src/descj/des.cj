package descj
from cryptocj import evpcj.*
from cryptocj import utils.*
from std import core.*

public class DES {
    // DES
    public static let desEcb: CIPHER = CIPHER(unsafe { EVP_des_ecb() }, "desEcb")

    public static let desCbc: CIPHER = CIPHER(unsafe { EVP_des_cbc() }, "desCbc")

    public static let desCfb64: CIPHER = CIPHER(unsafe { EVP_des_cfb64() }, "desCfb64")

    public static let desCfb1: CIPHER = CIPHER(unsafe { EVP_des_cfb1() }, "desCfb1")

    public static let desCfb8: CIPHER = CIPHER(unsafe { EVP_des_cfb8() }, "desCfb8")

    public static let desOfb: CIPHER = CIPHER(unsafe { EVP_des_ofb() }, "desOfb")

    // DES algorithm using two keys
    public static let desEde: CIPHER = CIPHER(unsafe { EVP_des_ede() }, "desEde")

    public static let desEdeEcb: CIPHER = CIPHER(unsafe { EVP_des_ede_ecb() }, "desEdeEcb")

    public static let desEdeCfb64: CIPHER = CIPHER(unsafe { EVP_des_ede_cfb64() }, "desEdeCfb64")

    public static let desEdeOfb: CIPHER = CIPHER(unsafe { EVP_des_ede_ofb() }, "desEdeOfb")

    public static let desEdeCbc: CIPHER = CIPHER(unsafe { EVP_des_ede_cbc() }, "desEdeCbc")

    // DES algorithm using three keys
    public static let desEde3: CIPHER = CIPHER(unsafe { EVP_des_ede3() }, "desEde3")

    public static let desEde3Ecb: CIPHER = CIPHER(unsafe { EVP_des_ede3_ecb() }, "desEde3Ecb")

    public static let desEde3Cfb64: CIPHER = CIPHER(unsafe { EVP_des_ede3_cfb64() }, "desEde3Cfb64")

    public static let desEde3Cfb1: CIPHER = CIPHER(unsafe { EVP_des_ede3_cfb1() }, "desEde3Cfb1")

    public static let desEde3Cfb8: CIPHER = CIPHER(unsafe { EVP_des_ede3_cfb8() }, "desEde3Cfb8")

    public static let desEde3Ofb: CIPHER = CIPHER(unsafe { EVP_des_ede3_ofb() }, "desEde3Ofb")

    public static let desEde3Ccbc: CIPHER = CIPHER(unsafe { EVP_des_ede3_cbc() }, "desEde3Ccbc")

    // DESX
    public static let desxCbc: CIPHER = CIPHER(unsafe { EVP_desx_cbc() }, "desxCbc")

    public static func encrypt(cipher: CIPHER, 
                        input: Array<UInt8>,
                        key: Array<UInt8>, 
                        iv: Array<UInt8>): Array<UInt8> {
        judgeKeyIvLenth(cipher, iv, key)      
        var evp_encrypt: EVP = EVP()
        var encryptData: Array<UInt8> = evp_encrypt.encrypt(cipher, input, key, iv)
        return encryptData              
    }
    public static func decrypt(cipher: CIPHER, 
                        input: Array<UInt8>, 
                        key: Array<UInt8>, 
                        iv: Array<UInt8>): Array<UInt8>{
        judgeKeyIvLenth(cipher, iv, key)
        var evp_decrypt: EVP = EVP()
        var decryptData: Array<UInt8> = evp_decrypt.decrypt(cipher, input, key, iv)  
        return decryptData              
    }

    static func judgeKeyIvLenth(cipher: CIPHER, iv: Array<UInt8>, key: Array<UInt8>): Unit {
        if(cipher.getName().contains("desEde3") || cipher.getName() == "desxCbc") {
            if(key.size != 24) {
                throw CryptoException("Please enter an 24-byte key")
            }
        } 
        if(cipher.getName().contains("desEde") && !cipher.getName().contains("desEde3")){
            if(key.size != 16) {
                throw CryptoException("Please enter an 16-byte key")
            }
        } 
        if(!cipher.getName().contains("desEde") && !cipher.getName().contains("desEde3") && !cipher.getName().contains("desxCbc")) {
            if(key.size != 8) {
                throw CryptoException("Please enter an 8-byte key")
            }
        }
        if(iv.size != 8) {
            throw CryptoException("Please enter an 8-byte iv")
        } 
    }
}