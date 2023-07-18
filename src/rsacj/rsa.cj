/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */


package rsacj
from crypto4cj import utils.*
from crypto4cj import biocj.*
from crypto4cj import digestcj.*
from crypto4cj import symmetrycj.*
from std import collection.*

/**
 * RSA encrypt decrypt padding modes
 *
 * @since 0.34.3
 */
public enum PADDING {
| RSA_PKCS1_PADDING
| RSA_NO_PADDING
| RSA_PKCS1_OAEP_PADDING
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
            case RSA_PKCS1_OAEP_PADDING => flen - 42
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
            case RSA_PKCS1_OAEP_PADDING => 4
            case RSA_X931_PADDING => 5
        }
    }
}

func bnBn2bin(a: CPointer<BIGNUM>): Array<UInt8> {
    let len = Int64(unsafe{ bnNumBits(a) / 8 })
    var too = unsafe { LibC.mallocCString(" " * (len + 1))}
    let retLen =  Int64(unsafe { BN_bn2bin(a, too) })
    let result = Array<UInt8>(retLen, item:0)
    var chars = too.getChars()
    unsafe {
        for(i in 0..retLen){
            result[i] = chars.read(i)
        }
        LibC.free(too)
    }
    return result
}


func bnBin2bn(data: Array<UInt8>): CPointer<BIGNUM> {
    let cStr = unsafe { LibC.mallocCString(" " * (data.size)) }
    unsafe{
        let chars = cStr.getChars()
        for(i in 0..data.size){
            chars.write(i, data[i])
        }
    }
    let ret: CPointer<BIGNUM> = bnNew()
    return unsafe { BN_bin2bn(cStr, Int32(data.size), ret) }    
}

public class RSA {
    var rsa: UInt64

    init() {
        let r: UInt64 = unsafe { RSA_new() }
        if (r == 0) {
            throw CryptoException("Rsa malloc failed")
        }
        this.rsa = r
    }

    init(d: UInt64) {
        this.rsa = d
    }

    func getRsa(): UInt64 {
        this.rsa
    }

    func free(): Unit {
        unsafe { RSA_free(this.getRsa()) }
        this.rsa = 0
    }

    ~init() {
        unsafe { RSA_free(rsa) }
    }

    public static func generateKey(bits: Int32): RSAPrivateKey {
        if(bits <= 0) {
            throw CryptoException("Bits should be greater than 0.")
        }
        var rsa: UInt64 = unsafe { RSA_generate_key(bits, 65537, CFunc<(Int32, Int32, CPointer<Unit>) -> CPointer<Unit>>(CPointer<Unit>()), CPointer<Unit>()) }
        let ret = unsafe { RSA_check_key(rsa) }
        if(ret != 1) {
            throw CryptoException("Illegal RSA key.")
        }
        RSAPrivateKey(rsa)
    }

    public static func setKey(n: Array<UInt8>,
                            e: Array<UInt8>,
                            d: Array<UInt8>,
                            p: Array<UInt8>,
                            q: Array<UInt8>,
                            dmp: Array<UInt8>,
                            dmq: Array<UInt8>,
                            iqmp: Array<UInt8>): RSAPrivateKey {
        let n0: CPointer<BIGNUM> = bnBin2bn(n)           
        let e0: CPointer<BIGNUM> = bnBin2bn(e)           
        let d0: CPointer<BIGNUM> = bnBin2bn(d)           
        let p0: CPointer<BIGNUM> = bnBin2bn(p)           
        let q0: CPointer<BIGNUM> = bnBin2bn(q)           
        let dmp0: CPointer<BIGNUM> = bnBin2bn(dmp)           
        let dmq0: CPointer<BIGNUM> = bnBin2bn(dmq)           
        let iqmp0: CPointer<BIGNUM> = bnBin2bn(iqmp)   
        var ret: Int32 = 0
        var key: RSA = RSA()
        ret = unsafe { RSA_set0_key(key.getRsa(), n0, e0, d0) }
        ret = unsafe { RSA_set0_factors(key.getRsa(), p0, q0) }
        ret = unsafe { RSA_set0_crt_params(key.getRsa(), dmp0, dmq0, iqmp0) }
        ret = unsafe { RSA_check_key(key.getRsa()) }
        if(ret != 1) {
            throw CryptoException("Illegal RSA key.")
        }
        RSAPrivateKey(key.getRsa())
    }

    public static func setPrivateKey(key: Array<UInt8>): RSAPrivateKey {
        var bio: BIO = BIO()
        bio.write(key)
        var priKey: RSA = RSA()

        let ptr = CPointer<UInt64>(unsafe { malloc(8) })
        unsafe { ptr.write(priKey.getRsa()) }
        let t: UInt64 = unsafe { d2i_RSAPrivateKey_bio(bio.getBio(), ptr) }
        bio.free()
        unsafe { free(ptr) }
        let ret = unsafe { RSA_check_key(t) }
        if(ret != 1) {
            throw CryptoException("Illegal RSA PrivateK key.")
        }
        RSAPrivateKey(t)
    }


    public static func setPublicKey(key: Array<UInt8>): RSAPublicKey {
        var bio: BIO = BIO()
        bio.write(key)
        var pubKey: RSA = RSA()
        let ptr = CPointer<UInt64>(unsafe { malloc(8) })
        unsafe { ptr.write(pubKey.getRsa()) }
        let t: UInt64 = unsafe { d2i_RSAPublicKey_bio(bio.getBio(), ptr) }
        bio.free()
        unsafe { free(ptr) }
        RSAPublicKey(t)
    }

    public static func readPriKeyfromFile(f: String, password: Array<UInt8>): RSAPrivateKey {
        var bio: BIO = BIO.newFile(f, "rb")
        let pass: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(password) }
        let t: UInt64 = unsafe { PEM_read_bio_RSAPrivateKey(bio.getBio(), CPointer<UInt64>(), CFunc<(CPointer<UInt8>, Int32, Int32, CPointer<Unit>) -> Int32>(CPointer<Int32>()), pass.pointer) }
        bio.free()
        unsafe {
            releaseArrayRawData(pass)
        }
        return RSAPrivateKey(t)
    }

    public static func readPubKeyfromFile(f: String): RSAPublicKey {
        var bio: BIO = BIO.newFile(f, "rb")
        let t: UInt64 = unsafe { PEM_read_bio_RSAPublicKey(bio.getBio(), CPointer<UInt64>(), CFunc<(CPointer<UInt8>, Int32, Int32, CPointer<Unit>) -> Int32>(CPointer<Int32>()), CPointer<Unit>()) }
        bio.free()
        return RSAPublicKey(t)
    }  

    // RSA_PKCS1_PADDING RSA_PKCS1_OAEP_PADDING RSA_NO_PADDING
    public static func publicKeyEncrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPublicKey): Array<UInt8> {
        if(inside.size == 0) {
            throw CryptoException("Please provide the data that needs to be encrypted")
        }
        let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
        let flen: Int32 = padding.getFlen(rsa.getSize())
        let outside: Array<UInt8> = Array<UInt8>(Int64(rsa.getSize()), item: 0)
        let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
        let len = unsafe { RSA_public_encrypt(flen, p1.pointer, p2.pointer, rsa.getNum(), padding.getPadding()) }
        if(len <= 0) {
            throw CryptoException("RSA_public_encrypt error")
        }
        var res: ArrayList<UInt8> = ArrayList<UInt8>(Int64(len))
        for(i in 0..Int64(len)) {
            let item = unsafe { p2.pointer.read(i) }
            res.append(item)
        }
        unsafe {
            releaseArrayRawData(p1)
            releaseArrayRawData(p2)
        }
        return res.toArray()
    }

    public static func privateKeyDecrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPrivateKey): Array<UInt8> {
        if(inside.size == 0) {
            throw CryptoException("Please provide the data that needs to be decrypted")
        }
        let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
        let outside: Array<UInt8> = Array<UInt8>(Int64(rsa.getSize()), item: 0)
        let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
        let len = unsafe { RSA_private_decrypt(rsa.getSize(), p1.pointer, p2.pointer, rsa.getNum(), padding.getPadding()) }
        if(len <= 0) {
            throw CryptoException("RSA_private_decrypt error")
        }
        let decryptLen: Int64 = unsafe { CString(p2.pointer).size() }
        var res: ArrayList<UInt8> = ArrayList<UInt8>(decryptLen)
        for(i in 0..decryptLen) {
            let item = unsafe { p2.pointer.read(i) }
            res.append(item)
        }
        unsafe {
            releaseArrayRawData(p1)
            releaseArrayRawData(p2)
        }
        return res.toArray()
    }

    // RSA_PKCS1_PADDING  RSA_X931_PADDING RSA_NO_PADDING
    public static func privateKeyEncrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPrivateKey): Array<UInt8> {
        if(inside.size == 0) {
            throw CryptoException("Please provide the data that needs to be encrypted")
        }
        let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
        let flen: Int32 = padding.getFlen(rsa.getSize())
        let outside: Array<UInt8> = Array<UInt8>(Int64(rsa.getSize()), item: 0)
        let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
        let len = unsafe { RSA_private_encrypt(flen, p1.pointer, p2.pointer, rsa.getNum(), padding.getPadding()) }
        if(len <= 0) {
            throw CryptoException("RSA_private_encrypt error")
        }
        var res: ArrayList<UInt8> = ArrayList<UInt8>(Int64(len))
        for(i in 0..Int64(len)) {
            let item = unsafe { p2.pointer.read(i) }
            res.append(item)
        }
        unsafe {
            releaseArrayRawData(p1)
            releaseArrayRawData(p2)
        }
        return res.toArray()
    }

    public static func publicKeyDecrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPublicKey): Array<UInt8> {
        if(inside.size == 0) {
            throw CryptoException("Please provide the data that needs to be decrypted")
        }
        let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
        let outside: Array<UInt8> = Array<UInt8>(Int64(rsa.getSize()), item: 0)
        let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
        let len = unsafe { RSA_public_decrypt(rsa.getSize(), p1.pointer, p2.pointer, rsa.getNum(), padding.getPadding()) }
        if(len <= 0) {
            throw CryptoException("RSA_public_decrypt error")
        }
        let decryptLen: Int64 = unsafe { CString(p2.pointer).size() }
        var res: ArrayList<UInt8> = ArrayList<UInt8>(decryptLen)
        for(i in 0..decryptLen) {
            let item = unsafe { p2.pointer.read(i) }
            res.append(item)
        }
        unsafe {
            releaseArrayRawData(p1)
            releaseArrayRawData(p2)
        }
        return res.toArray()
    }

    //私钥签名
    public static func sign(types: DigestType, data: Array<UInt8>, rsa: RSAPrivateKey): Array<UInt8> {
        let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
        var sigret: Array<UInt8> = Array<UInt8>(Int64(rsa.getSize()), item: 0)
        let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(sigret) }
        var siglen: UInt32 = 0
        let p3 = CPointer<UInt32>(unsafe { malloc(4) })
        unsafe { p3.write(siglen)}

        let ret = unsafe { RSA_sign(types.getDigestTypeId(), p1.pointer, UInt32(data.size), p2.pointer, p3, rsa.getNum()) }
        if(ret != 1) {
            unsafe { 
                releaseArrayRawData(p1)
                releaseArrayRawData(p2)
            }
            throw CryptoException("rsa sign error")
        }
        var sigretlen = unsafe {p3.read()}
        var res: ArrayList<UInt8> = ArrayList<UInt8>(Int64(sigretlen))
        for(i in 0..Int64(sigretlen)) {
            let item = unsafe { p2.pointer.read(i) }
            res.append(item)
        }
        unsafe { 
            releaseArrayRawData(p1)
            releaseArrayRawData(p2)
        }
        return res.toArray()
    }

    public static func verify(types: DigestType, data: Array<UInt8>, sigRet: Array<UInt8>, rsa: RSAPublicKey): Unit {
        let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
        let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(sigRet) }

        let ret = unsafe { RSA_verify(types.getDigestTypeId(), p1.pointer, UInt32(data.size), p2.pointer, UInt32(sigRet.size), rsa.getNum()) }
        if(ret != 1) {
            throw CryptoException("rsa verify error")
        }

        unsafe { 
            releaseArrayRawData(p1)
            releaseArrayRawData(p2) 
        }
    }
}

public class RSAPrivateKey {
    var prikey: RSA = RSA()

    init(privateKey: UInt64) {
        this.prikey = RSA(privateKey)
    }

    func getNum(): UInt64 {
        return this.prikey.getRsa()
    }

    public func getPrivateKey(): Array<UInt8> {
        let pri: UInt64 = unsafe { RSAPrivateKey_dup(this.prikey.getRsa()) }
        var bio: BIO = BIO()
        let ret: Int32 = unsafe { i2d_RSAPrivateKey_bio(bio.getBio(), pri)}
        if(ret != 1) {
            bio.free()
            throw CryptoException("RSA private key acquisition failed.") 
        }
        let arr: Array<UInt8> = bio.read()
        bio.free()
        return arr
    }

    public func getPublicKey(): Array<UInt8> {
        let pub: UInt64 = unsafe { RSAPublicKey_dup(this.prikey.getRsa()) }
        var bio: BIO = BIO()
        let ret: Int32 = unsafe { i2d_RSAPublicKey_bio(bio.getBio(), pub)}
        if(ret != 1) {
            bio.free()
            throw CryptoException("RSA prublic key acquisition failed.") 
        }
        let arr: Array<UInt8> = bio.read()
        bio.free()
        return arr
    }

    public func getN(): Array<UInt8> {
        let pk: UInt64 = unsafe { RSAPrivateKey_dup(this.prikey.getRsa()) }
        var n: CPointer<BIGNUM> = bnNew()
        n = unsafe { RSA_get0_n(pk) }
        let ret: Array<UInt8> = bnBn2bin(n)
        bnFree(n)
        return ret
    }

    public func getE(): Array<UInt8> {
        let pk: UInt64 = unsafe { RSAPrivateKey_dup(this.prikey.getRsa()) }
        var e: CPointer<BIGNUM> = bnNew()
        e = unsafe { RSA_get0_e(pk) }
        let ret: Array<UInt8> = bnBn2bin(e)
        bnFree(e)
        return ret
    }

    public func getD(): Array<UInt8> {
        let pk: UInt64 = unsafe { RSAPrivateKey_dup(this.prikey.getRsa()) }
        var d: CPointer<BIGNUM> = bnNew()
        d = unsafe { RSA_get0_d(pk) }
        let ret: Array<UInt8> = bnBn2bin(d)
        bnFree(d)
        return ret
    }

    public func getP(): Array<UInt8> {
        let pk: UInt64 = unsafe { RSAPrivateKey_dup(this.prikey.getRsa()) }
        var p: CPointer<BIGNUM> = bnNew()
        p = unsafe { RSA_get0_p(pk) }
        let ret: Array<UInt8> = bnBn2bin(p)
        bnFree(p)
        return ret
    }

    public func getQ(): Array<UInt8> {
        let pk: UInt64 = unsafe { RSAPrivateKey_dup(this.prikey.getRsa()) }
        var q: CPointer<BIGNUM> = bnNew()
        q = unsafe { RSA_get0_q(pk) }
        let ret: Array<UInt8> = bnBn2bin(q)
        bnFree(q)
        return ret
    }

    public func getDmp(): Array<UInt8> {
        let pk: UInt64 = unsafe { RSAPrivateKey_dup(this.prikey.getRsa()) }
        var dmp: CPointer<BIGNUM> = bnNew()
        dmp = unsafe { RSA_get0_dmp1(pk) }
        let ret: Array<UInt8> = bnBn2bin(dmp)
        bnFree(dmp)
        return ret
    }

    public func getDmq(): Array<UInt8> {
        let pk: UInt64 = unsafe { RSAPrivateKey_dup(this.prikey.getRsa()) }
        var dmq: CPointer<BIGNUM> = bnNew()
        dmq = unsafe { RSA_get0_dmq1(pk) }
        let ret: Array<UInt8> = bnBn2bin(dmq)
        bnFree(dmq)
        return ret
    }

    public func getIqmp(): Array<UInt8> {
        let pk: UInt64 = unsafe { RSAPrivateKey_dup(this.prikey.getRsa()) }
        var iqmp: CPointer<BIGNUM> = bnNew()
        iqmp = unsafe { RSA_get0_iqmp(pk) }
        let ret: Array<UInt8> = bnBn2bin(iqmp)
        bnFree(iqmp)
        return ret
    }

    public func getSize(): Int32 {
        let ret: Int32 = unsafe { RSA_size(this.prikey.getRsa()) }
        if (ret <= 0) {
            free()
            throw CryptoException("Rsa size is invalid")
        }
        return ret
    }

    public func writePriKeyToFile(f: String, enc: CIPHER, password: Array<UInt8>): Unit {
        var bio: BIO = BIO.newFile(f, "w")
        let psd: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(password) }
        let ret: Int32 = unsafe { PEM_write_bio_RSAPrivateKey(bio.getBio(), this.prikey.getRsa(), enc.getCipher(), psd.pointer, Int32(password.size), CFunc<(CString, Int32, Int32, CString) -> Int32>(CPointer<Int32>()), CPointer<Unit>()) }
        if(ret != 1) {
            throw CryptoException("PEM_write_bio_RSAPrivateKey error")
        }
        bio.free()
    }

    public func writePubKeyToFile(f: String): Unit {
        var bio: BIO = BIO.newFile(f, "w")
        let ret: Int32 = unsafe { PEM_write_bio_RSAPublicKey(bio.getBio(), this.prikey.getRsa()) }
        if(ret != 1) {
            throw CryptoException("PEM_write_bio_RSAPublicKey error")
        }
        bio.free()
    }

    public func free(): Unit {
        this.prikey.free()
    }
}

public class RSAPublicKey {
    var pubkey: RSA = RSA()

    init(publicKey: UInt64) {
        this.pubkey = RSA(publicKey)
    }
    func getNum(): UInt64 {
        return this.pubkey.getRsa()
    }
    public func getPublicKey(): Array<UInt8> {
        let pub: UInt64 = unsafe { RSAPublicKey_dup(this.pubkey.getRsa()) }
        var bio: BIO = BIO()
        let ret: Int32 = unsafe { i2d_RSAPublicKey_bio(bio.getBio(), pub)}
        if(ret != 1) {
            bio.free()
            throw CryptoException("RSA prublic key acquisition failed.") 
        }
        let arr: Array<UInt8> = bio.read()
        bio.free()
        return arr
    }

    public func getN(): Array<UInt8> {
        let pub: UInt64 = unsafe { RSAPublicKey_dup(this.pubkey.getRsa()) }
        var n: CPointer<BIGNUM> = bnNew()
        n = unsafe { RSA_get0_n(pub) }
        let ret: Array<UInt8> = bnBn2bin(n)
        bnFree(n)
        return ret
    }

    public func getE(): Array<UInt8> {
        let pub: UInt64 = unsafe { RSAPublicKey_dup(this.pubkey.getRsa()) }
        var e: CPointer<BIGNUM> = bnNew()
        e = unsafe { RSA_get0_e(pub) }
        let ret: Array<UInt8> = bnBn2bin(e)
        bnFree(e)
        return ret
    }

    public func getSize(): Int32 {
        let ret: Int32 = unsafe { RSA_size(this.pubkey.getRsa()) }
        if (ret <= 0) {
            free()
            throw CryptoException("Rsa size is invalid")
        }
        return ret
    }

    public func writePubKeyToFile(f: String): Unit {
        var bio: BIO = BIO.newFile(f, "w")
        let ret: Int32 = unsafe { PEM_write_bio_RSAPublicKey(bio.getBio(), this.pubkey.getRsa()) }
        if(ret != 1) {
            throw CryptoException("PEM_write_bio_RSAPublicKey error")
        }
        bio.free()
    }

    public func free(): Unit {
        this.pubkey.free()
    }

}