/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */


package rsacj
from cryptocj import utils.*
from std import collection.*

/**
 * RSA encrypt decrypt padding modes
 *
 * @since 0.34.3
 */
public enum PADDING {
| RSA_PKCS1_PADDING
| RSA_NO_PADDING
| RSA_X931_PADDING

    /*
     * Get flen number of values
     *
     * @return Int32 - Returns values of each type
     */
    public func getFlen(flen: Int32): Int32 {
        match (this) {
            case RSA_PKCS1_PADDING => flen - 11
            case RSA_NO_PADDING => flen
            case RSA_X931_PADDING => flen - 2
        }
    }
    /*
     * Get padding number of values
     *
     * @return Int32 - Returns values of each type
     */
    public func getPadding(): Int32 {
        match (this) {
            case RSA_PKCS1_PADDING => 1
            case RSA_NO_PADDING => 3
            case RSA_X931_PADDING => 5
        }
    }
}
/**
 * RSA signature verification type
 *
 * @since 0.34.3
 */
public enum RsaTypeId {
    | NID_md5
    | NID_md5_sha1
    | NID_sha1
    | NID_sha224
    | NID_sha256
    | NID_sha384
    | NID_sha512

    /*
     * Get various types of values
     *
     * @return Int32 - Returns values of each type
     */
    public func id(): Int32 {
        match (this) {
            case NID_md5 => 4
            case NID_md5_sha1 => 114
            case NID_sha1 => 64
            case NID_sha224 => 675
            case NID_sha256 => 672
            case NID_sha384 => 673
            case NID_sha512 => 674
        }
    }
}

/**
 * RSA structure
 *
 * @since 0.34.3
 */
public class RSA {
    var rsa: UInt64

    /*
     * Initialize RSA
     */
    public init() {
        this.rsa = 0
    }

    /*
     * Initialize RSA
     *
     * @params d - RSA ֵ
     */
    init(d: UInt64) {
        this.rsa = d
    }

    /*
     * Get RSA value
     *
     * @return UInt64
     */
    func getRsa(): UInt64 {
        this.rsa
    }

    /*
     * free RSA value
     *
     * @return Unit
     */
    func free(): Unit {
        unsafe { RSA_free_c(this.getRsa()) }
        this.rsa = 0
    }

    ~init() {
        unsafe { RSA_free_c(rsa) }
    }
}

/**
 * Create an empty rsa object.
 *
 * return UInt64
 */
public func rsaNew(): RSA {
    let rsa = unsafe { RSA_new_c() }
    // rsa = 0, malloc failed
    if (rsa == 0) {
        throw CryptoException("Rsa malloc failed")
    }
    RSA(rsa)
}

/*
 * Release RSA data structure
 *
 * @params rsa - RSA
 *
 * @return Unit
 */
public func rsaFree(rsa: RSA): Unit {
    rsa.free()
}

/*
 * Get the number of bytes of RSA key length
 *
 * @params rsa - RSA
 *
 * @return Int32
 */
public func rsaSize(rsa: RSA): Int32 {
    let ret = unsafe { RSA_size_c(rsa.getRsa()) }
    if (ret <= 0) {
        rsaFree(rsa)
        throw CryptoException("Rsa size is invalid")
    }
    return ret
}

/*
 * Generate public and private keys according to key parameters
 *
 * @params rsa - RSA
 * @params bits - bits(RSA length = bits/8)
 *
 * @return Unit
 */
public func rsaGenerateKey(rsa: RSA, bits: Int32): Int32 {
    if(bits <= 0) {
        throw CryptoException("Bits should be greater than 0.")
    }
    let ret = unsafe { RSA_generate_key_ex_c(rsa.getRsa(), bits) }
    ret
}

/*
 * This function validates RSA keys.
 *
 * @params rsa - RSA
 *
 * @return Int32 - returns 1 if rsa is a valid RSA key, and 0 otherwise.
 *                 -1 is returned if an error occurs while checking the key.
 */
public func rsaCheckKey(key: RSA): Int32 {
    if(key.getRsa() == 0) {
        throw CryptoException("Please check the public and private keys")
    }
    let ret = unsafe { RSA_check_key_c(key.getRsa()) }
    ret
}

/*
 * RSA encrypt with public keys.
 *
 * @params flen - The length of the plaintext
 * @params inside - plaintext to be encrypted
 * @params outside - stores the ciphertext
 * @params rsa - the public key RSA
 * @params padding - padding modes
 *
 * @return Int32 - the size of the ciphertext
 */
public func rsaPublicEncrypt(flen: Int32, inside: Array<UInt8>, outside: Array<UInt8>, rsa: RSA, padding: PADDING): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let len = unsafe { RSA_public_encrypt_c(flen, p1.pointer, p2.pointer, rsa.getRsa(), padding.getPadding()) }
    if(len <= 0) {
        throw CryptoException("RSA_public_encrypt_c error")
    }
    var arrTo: Array<UInt8> = p2.array
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    len
}

/*
 * RSA encrypt with private keys.
 *
 * @params flen - The length of the plaintext
 * @params inside - plaintext to be encrypted
 * @params outside - stores the ciphertext
 * @params rsa - the private key RSA
 * @params padding - padding modes
 *
 * @return Int32 - the size of the ciphertext
 */
public func rsaPrivateEncrypt(flen: Int32, inside: Array<UInt8>, outside: Array<UInt8>, rsa: RSA, padding: PADDING): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let len = unsafe { RSA_private_encrypt_c(flen, p1.pointer, p2.pointer, rsa.getRsa(), padding.getPadding()) }
    if(len <= 0) {
        throw CryptoException("RSA_private_encrypt_c error")
    }
    var arrTo: Array<UInt8> = p2.array
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    len
}

/*
 * RSA decrypt with private keys.
 *
 * @params flen - The length of the ciphertext
 * @params inside - ciphertext to be decrypted
 * @params outside - stores the plaintext
 * @params rsa - the private key RSA
 * @params padding - padding modes
 *
 * @return Int32 - the size of the plaintext
 */
public func rsaPrivateDecrypt(flen: Int32, inside: Array<UInt8>, outside: Array<UInt8>, rsa: RSA, padding: PADDING): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let len = unsafe { RSA_private_decrypt_c(flen, p1.pointer, p2.pointer, rsa.getRsa(), padding.getPadding()) }
    if(len <= 0) {
        throw CryptoException("RSA_private_decrypt_c error")
    }
    var arrTo: Array<UInt8> = p2.array
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    len
}

/*
 * RSA decrypt with public keys.
 *
 * @params flen - The length of the ciphertext
 * @params inside - ciphertext to be decrypted
 * @params outside - stores the plaintext
 * @params rsa - the public key RSA
 * @params padding - padding modes
 *
 * @return Int32 - the size of the plaintext
 */
public func rsaPublicDecrypt(flen: Int32, inside: Array<UInt8>, outside: Array<UInt8>, rsa: RSA, padding: PADDING): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    var len = unsafe { RSA_public_decrypt_c(flen, p1.pointer, p2.pointer, rsa.getRsa(), padding.getPadding()) }
    if(len <= 0) {
        throw CryptoException("RSA_public_decrypt_c error")
    }
    var arrTo: Array<UInt8> = p2.array
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    len
}

/*
 * RSA signature
 *
 * @params types - Rsa signature type
 * @params m - Signature data
 * @params m_len - Signature data length
 * @params sigret - Value after signing, rsaVerify params
 * @params rsa - RSA
 *
 * @return Int32 - returns 1 on signature success, 0 otherwise.
 *        UInt32 - Signature value length, rsaVerify params
 */
public func rsaSign(types: RsaTypeId, m: Array<UInt8>, m_len: UInt32, rsa: RSA): (Int32, Array<UInt8>) {
    var sigret: Array<UInt8> = Array<UInt8>(Int64(rsaSize(rsa)), item: 0)
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(m) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(sigret) }
    var siglen: UInt32 = 0
    let ptr = unsafe { malloc(4) }
    let p3 = unsafe {CPointer<UInt32>(ptr)}
    unsafe { p3.write(siglen)}

    let ret = unsafe { RSA_sign_c(types.id(), p1.pointer, m_len, p2.pointer, p3, rsa.getRsa()) }
    if(ret != 1) {
        unsafe { free(ptr) }
        throw CryptoException("rsaSign error")
    }
    var sigretlen = unsafe {p3.read()}
    var res: ArrayList<UInt8> = ArrayList<UInt8>(Int64(sigretlen))
    for(i in 0..Int64(sigretlen)) {
        let item = unsafe { p2.pointer.read(i) }
        res.append(item)
    }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { free(ptr) }
    (ret, res.toArray())
}

/*
 * RSA validation
 *
 * @params types - The rsa verification type is consistent with the signature type
 * @params m - Signature data
 * @params m_len - Signature data length
 * @params sigbuf - Value after signing --> rsaSign return
 * @params siglen - Signature value length --> rsaSign return
 * @params rsa - RSA
 *
 * @return Int32 - returns 1 on successful verification, 0 otherwise.
 */
public func rsaVerify(types: RsaTypeId, m: Array<UInt8>, m_len: UInt32, sigbuf: Array<UInt8>, rsa: RSA): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(m) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(sigbuf) }

    let ret = unsafe { RSA_verify_c(types.id(), p1.pointer, m_len, p2.pointer, UInt32(sigbuf.size), rsa.getRsa()) }
    if(ret != 1) {
        throw CryptoException("rsaVerify error")
    }

    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    ret
}

/*
 * Generate RSA public key pem file
 *
 * @params pub_key_fn - File Path
 * @params rsa - RSA
 * @params isPrint - Whether to print key information
 * @params format - 1: call PEM_write_bio_RSAPublicKey()
 *                  others: call PEM_write_bio_RSA_PUBKEY()
 * @return Unit
 */
public func pemWriteRsaPub(pub_key_fn: String, rsa: RSA, isPrint: Bool, format: Int32): Unit {
    if(pub_key_fn.size <= 0) {
        throw CryptoException("Please provide the path of RSA public key file!")
    }
    let endStr: String = pub_key_fn.substring(pub_key_fn.size - 4, 4)
    if(endStr != ".pem") {
        throw CryptoException("The end of the file name is .pem")
    }
    let ret = unsafe { PEM_write_bio_RSA_PUBKEY_c(unsafe { LibC.mallocCString(pub_key_fn) }, rsa.getRsa(), isPrint, format)}
    if(ret != 1) {
        throw CryptoException("RSA public key file generation failed!")
    }
}

/*
 * Generate RSA private key pem file
 *
 * @params pub_key_fn - File Path
 * @params rsa - RSA
 * @params isPrint - Whether to print key information
 *
 * @return Unit
 */
public func pemWriteRsaPri(pub_key_fn: String, rsa: RSA, isPrint: Bool): Unit {
    if(pub_key_fn.size <= 0) {
        throw CryptoException("Please provide the path of RSA private key file!")
    }
    let endStr: String = pub_key_fn.substring(pub_key_fn.size - 4, 4)
    if(endStr != ".pem") {
        throw CryptoException("The end of the file name is .pem")
    }
    let ret = unsafe { PEM_write_bio_RSAPrivateKey_c(unsafe { LibC.mallocCString(pub_key_fn) }, rsa.getRsa(), isPrint)}
    if(ret != 1) {
        throw CryptoException("RSA private key file generation failed!")
    }
}

/*
 * Read RSA private key from private key file
 *
 * @params pri_key_fn - File Path
 * @params isPrint - Whether to print key information
 *
 * @return RSA
 */
public func pemReadRsaPri(pri_key_fn: String, isPrint: Bool): RSA {
    if(pri_key_fn.size <= 0) {
        throw CryptoException("Please provide the path of RSA private key file!")
    }
    let endStr: String = pri_key_fn.substring(pri_key_fn.size - 4, 4)
    if(endStr != ".pem") {
        throw CryptoException("The end of the file name is .pem")
    }
    let ret = unsafe { PEM_read_bio_RSAPrivateKey_c(unsafe { LibC.mallocCString(pri_key_fn) }, isPrint)}

    if(ret == 0) {
        throw CryptoException("Please check the key")
    }
    return RSA(ret)
}

/*
 * Read RSA public key from public key file
 *
 * @params pub_key_fn - File Path
 * @params isPrint - Whether to print key information
 * @params format - 1: call PEM_read_bio_RSAPublicKey()
 *                  others: call PEM_read_bio_RSA_PUBKEY()
 *
 * @return RSA
 */
public func pemReadRsaPub(pub_key_fn: String, isPrint: Bool, format: Int32): RSA {
    if(pub_key_fn.size <= 0) {
        throw CryptoException("Please provide the path of RSA public key file!")
    }
    let endStr: String = pub_key_fn.substring(pub_key_fn.size - 4, 4)
    if(endStr != ".pem") {
        throw CryptoException("The end of the file name is .pem")
    }
    let ret = unsafe { PEM_read_bio_RSA_PUBKEY_c(unsafe { LibC.mallocCString(pub_key_fn) }, isPrint, format)}
    if(ret == 0) {
        throw CryptoException("Please check the key")
    }
    return RSA(ret)
}