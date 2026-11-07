/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2024. All rights reserved.
 */

package crypto_ffi.eccj
import crypto_ffi.utils.*
import crypto_ffi.bignumcj.*
import crypto_ffi.symmetrycj.*
import crypto_ffi.rsacj.*
import crypto_ffi.digestcj.*
import std.collection.*
import std.fs.*

let OPENSSL_EC_NAMED_CURVE: Int32 = 1

/* ====================================================================================
 * SM2 pure Cangjie implementation (fallback path)
 *
 * Background: On some platforms the libcrypto dynamic library has a defect in the SM2 encryption
 * path (ossl_sm2_encrypt internally reports malloc failure, causing EVP_PKEY_encrypt to fail), while the underlying
 * primitives (EC point multiplication, BIGNUM, SM3) work normally. Therefore, when the EVP path fails, the following
 * pure Cangjie implementation is used to complete SM2 encryption/decryption.
 *
 * The ciphertext format stays fully consistent with OpenSSL 3.x EVP output (can decrypt each other):
 *   SEQUENCE { INTEGER x1, INTEGER y1, OCTET STRING C3, OCTET STRING C2 }
 * ==================================================================================== */

let SM2_FIELD_SIZE: Int64 = 32   /* The SM2 curve is 256-bit, field elements are fixed-length 32 bytes */

/* Append one TLV to out */
func derAppendTLV(out: ArrayList<UInt8>, tag: UInt8, content: Array<UInt8>): Unit {
    out.add(tag)
    let n = content.size
    if (n < 0x80) {
        out.add(UInt8(n))
    } else {
        var numLenBytes: Int64 = 1
        var v = n >> 8
        while (v > 0) {
            numLenBytes += 1
            v = v >> 8
        }
        out.add(UInt8(0x80 | numLenBytes))
        for (i in 0..numLenBytes) {
            out.add(UInt8((n >> ((numLenBytes - 1 - i) * 8)) & 0xFF))
        }
    }
    out.add(all: content)
}

/* Fixed-length big-endian integer -> DER INTEGER minimal encoding (sign-bit zero padding, consistent with OpenSSL) */
func derEncodeInteger(b: Array<UInt8>): Array<UInt8> {
    var start = 0
    while (start < b.size - 1 && b[start] == 0) {
        start += 1
    }
    var content = b.slice(start, b.size - start)
    if ((content[0] & 0x80) != 0) {
        var withSign = ArrayList<UInt8>()
        withSign.add(0)
        withSign.add(all: content)
        content = withSign.toArray()
    }
    var out = ArrayList<UInt8>()
    derAppendTLV(out, 0x02, content)
    return out.toArray()
}

/* Parse the DER length field, returns (length, number of bytes consumed) */
func derReadLength(buf: Array<UInt8>, pos: Int64): (Int64, Int64) {
    if (pos >= buf.size) {
        throw CryptoException("Invalid SM2 ciphertext DER")
    }
    let first = buf[pos]
    if ((first & 0x80) == 0) {
        return (Int64(first), 1)
    }
    let numBytes = Int64(first & 0x7F)
    if (numBytes == 0 || numBytes > 8 || pos + 1 + numBytes > buf.size) {
        throw CryptoException("Invalid SM2 ciphertext DER")
    }
    var len: Int64 = 0
    for (i in 0..numBytes) {
        len = (len << 8) | Int64(buf[pos + 1 + i])
    }
    if (len < 0) {
        throw CryptoException("Invalid SM2 ciphertext DER")
    }
    return (len, 1 + numBytes)
}

/* Read one element starting at pos (validates tag), returns (content, total bytes of the element) */
func derReadElement(buf: Array<UInt8>, pos: Int64, expectTag: UInt8): (Array<UInt8>, Int64) {
    if (pos + 1 >= buf.size || buf[pos] != expectTag) {
        throw CryptoException("Invalid SM2 ciphertext DER")
    }
    let (len, lenBytes) = derReadLength(buf, pos + 1)
    let contentStart = pos + 1 + lenBytes
    if (contentStart + len > buf.size) {
        throw CryptoException("Invalid SM2 ciphertext DER")
    }
    return (buf.slice(contentStart, len), 1 + lenBytes + len)
}

/* X9.63 KDF (SM3), consistent with ossl_ecdh_kdf_X9_63 */
func sm2Kdf(z: Array<UInt8>, outLen: Int64): Array<UInt8> {
    var t = ArrayList<UInt8>()
    var ct: Int64 = 1
    let rounds = (outLen + 31) / 32
    for (_ in 0..rounds) {
        var input = ArrayList<UInt8>()
        input.add(all: z)
        input.add(UInt8((ct >> 24) & 0xFF))
        input.add(UInt8((ct >> 16) & 0xFF))
        input.add(UInt8((ct >> 8) & 0xFF))
        input.add(UInt8(ct & 0xFF))
        t.add(all: Digest.digest(DigestType.sm3, input.toArray()))
        ct += 1
    }
    return t.toArray().slice(0, outLen)
}

/* C3 = SM3(x2 || M || y2) */
func sm2Hash(x2y2: Array<UInt8>, msg: Array<UInt8>): Array<UInt8> {
    var input = ArrayList<UInt8>()
    input.add(all: x2y2.slice(0, SM2_FIELD_SIZE))
    input.add(all: msg)
    input.add(all: x2y2.slice(SM2_FIELD_SIZE, SM2_FIELD_SIZE))
    return Digest.digest(DigestType.sm3, input.toArray())
}

/* BIGNUM -> fixed-length big-endian byte array */
func bnToFixedBytes(bn: CPointer<BIGNUM>, size: Int64): Array<UInt8> {
    let buf = Array<UInt8>(size, repeat: 0)
    let p = unsafe { acquireArrayRawData(buf) }
    let ret = unsafe { BN_bn2binpad(bn, p.pointer, Int32(size)) }
    unsafe { releaseArrayRawData(p) }
    if (ret != Int32(size)) {
        throw CryptoException("SM2 bn2binpad error")
    }
    return buf
}

func sm2ConcatX2Y2(x2: CPointer<BIGNUM>, y2: CPointer<BIGNUM>): Array<UInt8> {
    let x2y2 = Array<UInt8>(SM2_FIELD_SIZE * 2, repeat: 0)
    let x2b = bnToFixedBytes(x2, SM2_FIELD_SIZE)
    let y2b = bnToFixedBytes(y2, SM2_FIELD_SIZE)
    for (i in 0..SM2_FIELD_SIZE * 2) {
        x2y2[i] = if (i < SM2_FIELD_SIZE) { x2b[i] } else { y2b[i - SM2_FIELD_SIZE] }
    }
    return x2y2
}

/*
 * SM2 encryption (pure Cangjie implementation):
 *   1. Randomly select k in [1, n-1]
 *   2. C1 = k*G, (x2, y2) = k*P
 *   3. t = KDF(x2||y2, msgLen); C2 = M XOR t
 *   4. C3 = SM3(x2 || M || y2)
 *   5. Output DER: SEQUENCE { INTEGER x1, INTEGER y1, OCTETSTRING C3, OCTETSTRING C2 }
 */
func sm2EncryptCj(msg: Array<UInt8>, ecKey: UInt64): Array<UInt8> {
    let group = unsafe { EC_KEY_get0_group(ecKey) }
    let pub = unsafe { EC_KEY_get0_public_key(ecKey) }
    let order = unsafe { EC_GROUP_get0_order(group) }
    let ctx = bnCtxNew()

    let k = bnNew()
    let c1 = unsafe { EC_POINT_new(group) }
    let kp = unsafe { EC_POINT_new(group) }
    let x1 = bnNew()
    let y1 = bnNew()
    let x2 = bnNew()
    let y2 = bnNew()
    try {
        bnRandRange(k, order)
        if (bnIsZero(k)) {
            throw CryptoException("SM2 random k generation error")
        }
        /* C1 = k*G */
        if (unsafe { EC_POINT_mul(group, c1, k, 0, CPointer<BIGNUM>(), ctx) } != 1) {
            throw CryptoException("SM2 compute C1 error")
        }
        /* (x2, y2) = k*P */
        if (unsafe { EC_POINT_mul(group, kp, CPointer<BIGNUM>(), pub, k, ctx) } != 1) {
            throw CryptoException("SM2 compute kP error")
        }
        if (unsafe { EC_POINT_get_affine_coordinates(group, c1, x1, y1, ctx) } != 1) {
            throw CryptoException("SM2 get C1 coordinates error")
        }
        if (unsafe { EC_POINT_get_affine_coordinates(group, kp, x2, y2, ctx) } != 1) {
            throw CryptoException("SM2 get kP coordinates error")
        }

        let x2y2 = sm2ConcatX2Y2(x2, y2)
        /* C2 = M XOR KDF(x2||y2, msgLen) */
        let mask = sm2Kdf(x2y2, msg.size)
        let c2 = Array<UInt8>(msg.size, repeat: 0)
        for (i in 0..msg.size) {
            c2[i] = msg[i] ^ mask[i]
        }
        /* C3 = SM3(x2 || M || y2) */
        let c3 = sm2Hash(x2y2, msg)

        let seq = ArrayList<UInt8>()
        seq.add(all: derEncodeInteger(bnToFixedBytes(x1, SM2_FIELD_SIZE)))
        seq.add(all: derEncodeInteger(bnToFixedBytes(y1, SM2_FIELD_SIZE)))
        derAppendTLV(seq, 0x04, c3)
        derAppendTLV(seq, 0x04, c2)
        let out = ArrayList<UInt8>()
        derAppendTLV(out, 0x30, seq.toArray())
        return out.toArray()
    } finally {
        bnFree(k)
        bnFree(x1)
        bnFree(y1)
        bnFree(x2)
        bnFree(y2)
        unsafe {
            EC_POINT_free(c1)
            EC_POINT_free(kp)
        }
        bnCtxFree(ctx)
    }
}

/*
 * SM2 decryption (pure Cangjie implementation):
 *   1. Parse DER to get x1, y1, C3, C2
 *   2. (x2, y2) = d*C1
 *   3. M = C2 XOR KDF(x2||y2, C2Len)
 *   4. Verify SM3(x2 || M || y2) == C3
 */
func sm2DecryptCj(ct: Array<UInt8>, ecKey: UInt64): Array<UInt8> {
    if (ct.size < 2 || ct[0] != 0x30) {
        throw CryptoException("Invalid SM2 ciphertext DER")
    }
    let (seqLen, seqHdr) = derReadLength(ct, 1)
    if (1 + seqHdr + seqLen != ct.size) {
        throw CryptoException("Invalid SM2 ciphertext DER")
    }
    var pos = 1 + seqHdr
    let (x1Bytes, n1) = derReadElement(ct, pos, 0x02)
    pos += n1
    let (y1Bytes, n2) = derReadElement(ct, pos, 0x02)
    pos += n2
    let (c3, n3) = derReadElement(ct, pos, 0x04)
    pos += n3
    let (c2, n4) = derReadElement(ct, pos, 0x04)
    pos += n4
    if (pos != ct.size || c3.size != 32) {
        throw CryptoException("Invalid SM2 ciphertext DER")
    }

    let group = unsafe { EC_KEY_get0_group(ecKey) }
    let d = unsafe { EC_KEY_get0_private_key(ecKey) }
    let ctx = bnCtxNew()

    let x1 = bnNew()
    let y1 = bnNew()
    let x2 = bnNew()
    let y2 = bnNew()
    let c1 = unsafe { EC_POINT_new(group) }
    let p2 = unsafe { EC_POINT_new(group) }
    let px1 = unsafe { acquireArrayRawData(x1Bytes) }
    let py1 = unsafe { acquireArrayRawData(y1Bytes) }
    try {
        unsafe { BN_bin2bn(px1.pointer, Int32(x1Bytes.size), x1) }
        unsafe { BN_bin2bn(py1.pointer, Int32(y1Bytes.size), y1) }
        if (unsafe { EC_POINT_set_affine_coordinates(group, c1, x1, y1, ctx) } != 1) {
            throw CryptoException("SM2 set C1 coordinates error")
        }
        /* (x2, y2) = d*C1 */
        if (unsafe { EC_POINT_mul(group, p2, CPointer<BIGNUM>(), c1, d, ctx) } != 1) {
            throw CryptoException("SM2 compute dC1 error")
        }
        if (unsafe { EC_POINT_get_affine_coordinates(group, p2, x2, y2, ctx) } != 1) {
            throw CryptoException("SM2 get dC1 coordinates error")
        }

        let x2y2 = sm2ConcatX2Y2(x2, y2)
        let mask = sm2Kdf(x2y2, c2.size)
        let msg = Array<UInt8>(c2.size, repeat: 0)
        for (i in 0..c2.size) {
            msg[i] = c2[i] ^ mask[i]
        }
        if (sm2Hash(x2y2, msg) != c3) {
            throw CryptoException("SM2 C3 verify failed")
        }
        return msg
    } finally {
        unsafe {
            releaseArrayRawData(px1)
            releaseArrayRawData(py1)
        }
        bnFree(x1)
        bnFree(y1)
        bnFree(x2)
        bnFree(y2)
        unsafe {
            EC_POINT_free(c1)
            EC_POINT_free(p2)
        }
        bnCtxFree(ctx)
    }
}


public class EC {

    public static func generateKey(curveId: CurvesId): ECPrivateKey {
        var ret: Int32 = 0
        let eckey: UInt64 = unsafe { EC_KEY_new_by_curve_name(curveId.getCurveId()) }

        ret = unsafe { EC_KEY_generate_key(eckey) }
        if(ret == 0) {
            throw CryptoException("EC generate key error")
        }

        ret = unsafe { EC_KEY_check_key(eckey) }
        if(ret == 0) {
            throw CryptoException("EC check key error")
        }

        return ECPrivateKey(eckey)
    }

    public static func setPrivateKeyDER(key: Array<UInt8>): ECPrivateKey {
        let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(key) }
        let pp = CPointer<CPointer<UInt8>>(LibC.malloc<UInt64>(count: 1))
        unsafe { pp.write(p.pointer) }
        let ret: UInt64 = unsafe { d2i_ECPrivateKey(CPointer<CPointer<UInt64>>(), pp, key.size) }
        unsafe {
            LibC.free(pp)
            releaseArrayRawData(p) 
        }
        if(ret == 0) {
            throw CryptoException("Invalid private key DER")
        } 
        return ECPrivateKey(ret)
    }

    public static func setPublicKeyDER(curveId: CurvesId, key: Array<UInt8>): ECPublicKey {
        let eckey_pub: UInt64 = unsafe { EC_KEY_new_by_curve_name(curveId.getCurveId())}    
        let cp_pub1 = CPointer<UInt64>(LibC.malloc<UInt64>(count: 8))
        unsafe { 
            cp_pub1.write(eckey_pub) 
            EC_KEY_set_asn1_flag(eckey_pub, OPENSSL_EC_NAMED_CURVE)
        }

        let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(key) }
        let pp = CPointer<CPointer<UInt8>>(LibC.malloc<UInt64>(count: 1))
        unsafe { pp.write(p.pointer) }
        let pubkey: UInt64 = unsafe { o2i_ECPublicKey(cp_pub1, pp, key.size) }
        unsafe {
            LibC.free(cp_pub1)
            LibC.free(pp)
            releaseArrayRawData(p) 
        }
        if(pubkey == 0) {
            throw CryptoException("Invalid public key DER")
        }
        return ECPublicKey(pubkey)
    }

    public static func readPriKeyfromFile(f: String, password!: String = ""): ECPrivateKey {
        if(!exists(f)) {
            throw CryptoException("The file does not exist")
        }
        var bio: BIO = BIO.newFile(f, "rb")
        var t: UInt64 = 0
        if(password.size == 0) {
            t = unsafe { PEM_read_bio_ECPrivateKey(bio.getBio(), CPointer<UInt64>(), CFunc<(CPointer<UInt8>, Int32, Int32, CPointer<Unit>) -> Int32>(CPointer<Int32>()), CString(CPointer<UInt8>())) }      
        } else {
            let pass: CString = unsafe {LibC.mallocCString(password)} 
            t = unsafe { PEM_read_bio_ECPrivateKey(bio.getBio(), CPointer<UInt64>(), CFunc<(CPointer<UInt8>, Int32, Int32, CPointer<Unit>) -> Int32>(CPointer<Int32>()), pass) }
             unsafe {
                LibC.free(pass)
            }
        } 
        if(t == 0) {
            bio.free()
            throw CryptoException("Illegal EC Private key DER.")
        }
        bio.free() 
        return ECPrivateKey(t)
    }

    public static func readPubKeyfromFile(f: String): ECPublicKey {
        if(!exists(f)) {
            throw CryptoException("The file does not exist")
        }
        var bio: BIO = BIO.newFile(f, "rb")
        let t: UInt64 = unsafe { PEM_read_bio_EC_PUBKEY(bio.getBio(), CPointer<UInt64>(), CFunc<(CPointer<UInt8>, Int32, Int32, CPointer<Unit>) -> Int32>(CPointer<Int32>()), CPointer<Unit>()) }
        if(t == 0) {
            bio.free()
            throw CryptoException("Illegal EC public key DER.")
        }
        bio.free() 
        return ECPublicKey(t)
    } 

    public static func sign(data: Array<UInt8>, key: ECPrivateKey): Array<UInt8> {
        let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
        var sigret: Array<UInt8> = Array<UInt8>(Int64(key.getSize()), repeat: 0)
        let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(sigret) }
        var siglen: Int32 = 0
        let p3 = CPointer<Int32>(unsafe { LibC.malloc<Int32>(count: 4) })
        unsafe { p3.write(siglen)}

        let ret = unsafe { ECDSA_sign(0, p1.pointer, Int32(data.size), p2.pointer, p3, key.getNum()) }
        if(ret != 1) {
            unsafe { 
                releaseArrayRawData(p1)
                releaseArrayRawData(p2)
                LibC.free(p3)
                key.free()
            }
            throw CryptoException("ECDSA sign error")
        }
        var sigretlen = unsafe {p3.read()}
        var res: ArrayList<UInt8> = ArrayList<UInt8>(Int64(sigretlen))
        for(i in 0..Int64(sigretlen)) {
            let item = unsafe { p2.pointer.read(i) }
            res.add(item)
        }
        unsafe { 
            releaseArrayRawData(p1)
            releaseArrayRawData(p2)
            LibC.free(p3)
        }
        return res.toArray()
    }

    public static func verify(data: Array<UInt8>, sigRet: Array<UInt8>, key: ECPublicKey): Unit {
        let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
        let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(sigRet) }

        let ret = unsafe { ECDSA_verify(0, p1.pointer, UInt32(data.size), p2.pointer, UInt32(sigRet.size), key.getNum()) }
        if(ret != 1) {
            unsafe {
                releaseArrayRawData(p1)
                releaseArrayRawData(p2) 
            }
            key.free()
            throw CryptoException("rsa verify error")
        }

        unsafe {
            releaseArrayRawData(p1)
            releaseArrayRawData(p2) 
        }
    }

    /*
     * SM2 public key encryption.
     * First goes through the OpenSSL EVP native path; if that fails (some platforms' libcrypto has a defect in the SM2
     * encryption path), falls back to the pure Cangjie implementation (output format is consistent with OpenSSL).
     */
    public static func encrypt(data: Array<UInt8>, key: ECPublicKey): Array<UInt8> {
        if(key.getCurveName().toString() != "NID_sm2") {
            throw CryptoException("The elliptical curve should be NID_sm2")
        }
        if (let Some(ct) <- tryEvpEncrypt(data, key)) {
            return ct
        }
        return sm2EncryptCj(data, key.getNum())
    }

    /* OpenSSL EVP encryption path, returns None on failure (does not free the caller's key) */
    static func tryEvpEncrypt(data: Array<UInt8>, key: ECPublicKey): ?Array<UInt8> {
        let evppkey: UInt64 = unsafe { EVP_PKEY_new() }
        if (unsafe { EVP_PKEY_set1_EC_KEY(evppkey, key.getNum()) } != 1) {
            unsafe { EVP_PKEY_free(evppkey) }
            return None
        }
        let ctx: UInt64 = unsafe { EVP_PKEY_CTX_new(evppkey, 0) }
        var result: ?Array<UInt8> = None
        if (unsafe { EVP_PKEY_encrypt_init(ctx) } == 1) {
            let outlen = CPointer<UInt64>(LibC.malloc<UInt64>(count: 1))
            unsafe { outlen.write(0) }
            let inbuf = unsafe { acquireArrayRawData(data) }
            /* First call: query the output length */
            if (unsafe { EVP_PKEY_encrypt(ctx, CPointer<UInt8>(), outlen, inbuf.pointer, UInt64(data.size)) } == 1) {
                let outbufLen = unsafe { outlen.read() }
                let outbuf = Array<UInt8>(Int64(outbufLen), repeat: 0)
                let outbufP = unsafe { acquireArrayRawData(outbuf) }
                let ret = unsafe { EVP_PKEY_encrypt(ctx, outbufP.pointer, outlen, inbuf.pointer, UInt64(data.size)) }
                unsafe { releaseArrayRawData(outbufP) }
                if (ret == 1) {
                    result = Some(outbuf)
                }
            }
            unsafe {
                releaseArrayRawData(inbuf)
                LibC.free(outlen)
            }
        }
        unsafe {
            EVP_PKEY_free(evppkey)
            EVP_PKEY_CTX_free(ctx)
        }
        return result
    }

    /*
     * SM2 private key decryption.
     * First goes through the OpenSSL EVP native path; if that fails, falls back to the pure Cangjie implementation.
     */
    public static func decrypt(data: Array<UInt8>, key: ECPrivateKey): Array<UInt8> {
        if(key.getCurveName().toString() != "NID_sm2") {
            throw CryptoException("The elliptical curve should be NID_sm2")
        }
        if (let Some(pt) <- tryEvpDecrypt(data, key)) {
            return pt
        }
        return sm2DecryptCj(data, key.getNum())
    }

    /* OpenSSL EVP decryption path, returns None on failure (does not free the caller's key) */
    static func tryEvpDecrypt(data: Array<UInt8>, key: ECPrivateKey): ?Array<UInt8> {
        let evppkey: UInt64 = unsafe { EVP_PKEY_new() }
        if (unsafe { EVP_PKEY_set1_EC_KEY(evppkey, key.getNum()) } != 1) {
            unsafe { EVP_PKEY_free(evppkey) }
            return None
        }
        let ctx: UInt64 = unsafe { EVP_PKEY_CTX_new(evppkey, 0) }
        var result: ?Array<UInt8> = None
        if (unsafe { EVP_PKEY_decrypt_init(ctx) } == 1) {
            let outlen = CPointer<UInt64>(LibC.malloc<UInt64>(count: 1))
            unsafe { outlen.write(0) }
            let inbuf = unsafe { acquireArrayRawData(data) }
            /* First call: query the output length */
            if (unsafe { EVP_PKEY_decrypt(ctx, CPointer<UInt8>(), outlen, inbuf.pointer, UInt64(data.size)) } == 1) {
                let outbufLen = unsafe { outlen.read() }
                let outbuf = Array<UInt8>(Int64(outbufLen), repeat: 0)
                let outbufP = unsafe { acquireArrayRawData(outbuf) }
                let ret = unsafe { EVP_PKEY_decrypt(ctx, outbufP.pointer, outlen, inbuf.pointer, UInt64(data.size)) }
                unsafe { releaseArrayRawData(outbufP) }
                if (ret == 1) {
                    result = Some(outbuf)
                }
            }
            unsafe {
                releaseArrayRawData(inbuf)
                LibC.free(outlen)
            }
        }
        unsafe {
            EVP_PKEY_free(evppkey)
            EVP_PKEY_CTX_free(ctx)
        }
        return result
    }

    public static func dhComputeKey(privateKey: ECPrivateKey, publicKey: ECPublicKey): Array<UInt8> {
        let len: Int32 = privateKey.getSize()
        let buf: Array<UInt8> = Array<UInt8>(Int64(len), repeat: 0)
        let bufp: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(buf)}
        let ret: Int32 = unsafe { ECDH_compute_key(bufp.pointer, len, publicKey.getPublicKeyPoint(), privateKey.getNum(), CFunc<(CPointer<Unit>, Int32, CPointer<Unit>, CPointer<Int32>) -> (CPointer<Unit>)>(CPointer<Unit>())) }
        unsafe { releaseArrayRawData(bufp) }
        return buf.slice(0, Int64(ret))
    }
}

public class ECPrivateKey {
    var eckey: UInt64 = 0
    
    init() {
        this.eckey = 0
    }
    init(k: UInt64) {
        this.eckey = k
    }

    func free(): Unit {
        unsafe { EC_KEY_free(this.eckey) }
    }

    func getNum(): UInt64 {
        return this.eckey
    }
    public func getSize(): Int32 {
        return unsafe {ECDSA_size(this.eckey) }
    }

    public func getPrivateKeyDER(): Array<UInt8> {
        var ret: Int32 = unsafe { i2d_ECPrivateKey(this.eckey, CPointer<CPointer<UInt8>>())}
        let out: Array<UInt8> = Array<UInt8>(Int64(ret), repeat: 0)
        let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(out) }
        let pp = CPointer<CPointer<UInt8>>(LibC.malloc<UInt64>(count: 1))
        unsafe { pp.write(p.pointer) }
        ret = unsafe { i2d_ECPrivateKey(this.eckey, pp)}
        unsafe {
            releaseArrayRawData(p)
            LibC.free(pp)
        }
        if(ret == 0) {
            free()
            throw CryptoException("EC private key acquisition failed.") 
        }

        return out
    }
    
    public func getPublicKeyDER(): Array<UInt8> {
        var ret: Int32 = unsafe { i2o_ECPublicKey(this.eckey, CPointer<CPointer<UInt8>>())}
        let out: Array<UInt8> = Array<UInt8>(Int64(ret), repeat: 0)
        let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(out) }
        let pp = CPointer<CPointer<UInt8>>(LibC.malloc<UInt64>(count: 1))
        unsafe { pp.write(p.pointer) }
        ret = unsafe { i2o_ECPublicKey(this.eckey, pp)}
        unsafe {
            releaseArrayRawData(p)
            LibC.free(pp)
        }
        if(ret == 0) {
            free()
            throw CryptoException("EC public key acquisition failed.") 
        } 
        return out
    }

    public func getPrivateKey(): Array<UInt8> {
        let keyPair: UInt64 = unsafe { EC_KEY_dup(this.eckey)}
        if(keyPair == 0) {
            free()
            throw CryptoException("EVP_PKEY_get0_EC_KEY error")
        }
        var n: CPointer<BIGNUM> = bnNew()
        n = unsafe { EC_KEY_get0_private_key(keyPair) }
        let ret: Array<UInt8> = bnToArray(n)
        bnFree(n)
        return ret
    }

    public func getPublicKey(): Array<UInt8> {
        let keyPair: UInt64 = unsafe { EC_KEY_dup(this.eckey)}
        if(keyPair == 0) {
            free()
            throw CryptoException("EVP_PKEY_get0_EC_KEY error")
        }
        let ecpoint: UInt64 = unsafe { EC_KEY_get0_public_key(this.eckey) }
        if(ecpoint == 0 ) {
            free()
            throw CryptoException("EC_KEY_get0_public_key error") 
        }

        let pointConversion: Int32 = unsafe { EC_KEY_get_conv_form(this.eckey) }
        let ecgroup: UInt64 = unsafe { EC_KEY_get0_group(this.eckey) }
        let buf: Array<UInt8> = Array<UInt8>(1024, repeat: 0)
        let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(buf) }
        let ret: Int32 = unsafe { EC_POINT_point2oct(ecgroup, ecpoint, pointConversion, p.pointer, Int32(buf.size), 0)}
        unsafe { releaseArrayRawData(p) }
        return buf.slice(0, Int64(ret))
    }
     
    public func getCurveXYZ(): (Array<UInt8>, Array<UInt8>, Array<UInt8>) {
        let ecpoint: UInt64 = unsafe { EC_KEY_get0_public_key(this.eckey) }
        if(ecpoint == 0 ) {
            free()
           throw CryptoException("EC_KEY_get0_public_key error") 
        }

        let ecgroup: UInt64 = unsafe { EC_KEY_get0_group(this.eckey) }
        if(ecgroup == 0 ) {
            free()
            throw CryptoException("EC_KEY_get0_group error") 
        }

        let ctx: CPointer<BN_CTX> = bnCtxNew()
        let x: CPointer<BIGNUM> = bnNew()
        let y: CPointer<BIGNUM> = bnNew()
        let z: CPointer<BIGNUM> = bnNew()
        let ret: Int32 = unsafe { EC_POINT_get_Jprojective_coordinates_GFp(ecgroup, ecpoint, x, y, z, ctx) }
        if(ret != 1) {
            bnFree(x)
            bnFree(y)
            bnFree(z)
            bnCtxFree(ctx)
            throw CryptoException("EC_POINT_get_affine_coordinates error") 
        }
        return (bnToArray(x), bnToArray(y), bnToArray(z))
    }

    public func getCurvePAB(): (Array<UInt8>, Array<UInt8>, Array<UInt8>) {
        let ecgroup: UInt64 = unsafe { EC_KEY_get0_group(this.eckey) }
        if(ecgroup == 0 ) {
            free()
            throw CryptoException("EC_KEY_get0_group error") 
        }

        let ctx: CPointer<BN_CTX> = bnCtxNew()
        let p: CPointer<BIGNUM> = bnNew()
        let a: CPointer<BIGNUM> = bnNew()
        let b: CPointer<BIGNUM> = bnNew()
        let ret: Int32 = unsafe { EC_GROUP_get_curve_GFp(ecgroup, p, a, b, ctx) }
        if(ret != 1) {
            bnFree(p)
            bnFree(a)
            bnFree(b)
            bnCtxFree(ctx)
            throw CryptoException("EC_GROUP_get_curve_GFp error") 
        }
        return (bnToArray(p), bnToArray(a), bnToArray(b))
    }

    public func writePriKeyToFile(f: String, enc!: CIPHER = CIPHER(0), password!: String = ""): Unit {
        var bio: BIO = BIO.newFile(f, "w")
        var ret: Int32 = 0
        if(password.size == 0) {
            ret = unsafe { PEM_write_bio_ECPrivateKey(bio.getBio(), this.eckey, 0, CString(CPointer<UInt8>()), 0, CFunc<(CString, Int32, Int32, CString) -> Int32>(CPointer<Int32>()), CPointer<Unit>()) }
        } else {
            if(password.size < 4 ) {
                throw CryptoException("Password length must be at least 4")
            }
            let psd: CString = unsafe {LibC.mallocCString(password)} 
            ret = unsafe { PEM_write_bio_ECPrivateKey(bio.getBio(), this.eckey, enc.getCipher(), psd, Int32(password.size), CFunc<(CString, Int32, Int32, CString) -> Int32>(CPointer<Int32>()), CPointer<Unit>()) }    
            unsafe {LibC.free(psd)}
        }
        bio.free()
        if(ret != 1) {
            unsafe { EC_KEY_free(this.eckey)}
            throw CryptoException("PEM_write_bio_PrivateKey error")
        }  
        
    }

    public func writePubKeyToFile(f: String): Unit {
        var bio: BIO = BIO.newFile(f, "w")
        let ret: Int32 = unsafe { PEM_write_bio_EC_PUBKEY(bio.getBio(), this.eckey) }
        bio.free()
        if(ret != 1) {
            unsafe {EC_KEY_free(this.eckey)}
            throw CryptoException("PEM_write_bio_PUBKEY error")
        }    
    }

    public func getCurveName(): CurvesId {
        let group: UInt64 = unsafe { EC_KEY_get0_group(this.eckey) }
        let nid: Int32 = unsafe { EC_GROUP_get_curve_name(group) }
        return getCurveName(nid)
    }

}


public class ECPublicKey {
    var pubkey: UInt64 = 0

    init(publicKey: UInt64) {
        this.pubkey = publicKey
    }

    func getNum(): UInt64 {
        return this.pubkey
    }

    func free(): Unit {
        unsafe { EC_KEY_free(this.pubkey) }
    }

    public func getSize(): Int32 {
        return unsafe {ECDSA_size(this.pubkey) }
    }

    public func writePubKeyToFile(f: String): Unit {
        var bio: BIO = BIO.newFile(f, "w")
        let ret: Int32 = unsafe { PEM_write_bio_EC_PUBKEY(bio.getBio(), this.pubkey) }
        bio.free()
        if(ret != 1) {
            unsafe {EC_KEY_free(this.pubkey)}
            throw CryptoException("PEM_write_bio_PUBKEY error")
        }     
    }

    public func getPublicKeyDER(): Array<UInt8> {
        var ret: Int32 = unsafe { i2o_ECPublicKey(this.pubkey, CPointer<CPointer<UInt8>>())}
        let out: Array<UInt8> = Array<UInt8>(Int64(ret), repeat: 0)
        let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(out) }
        let pp = CPointer<CPointer<UInt8>>(LibC.malloc<UInt64>(count: 1))
        unsafe { pp.write(p.pointer) }
        ret = unsafe { i2o_ECPublicKey(this.pubkey, pp)}
        unsafe {
            releaseArrayRawData(p)
            LibC.free(pp)
        }
        if(ret == 0) {
            free()
            throw CryptoException("EC public key acquisition failed.") 
        }  
        return out
    }

    public func getCurveXYZ(): (Array<UInt8>, Array<UInt8>, Array<UInt8>) {
        let ecpoint: UInt64 = unsafe { EC_KEY_get0_public_key(this.pubkey) }
        if(ecpoint == 0 ) {
            free()
            throw CryptoException("EC_KEY_get0_public_key error") 
        }

        let ecgroup: UInt64 = unsafe { EC_KEY_get0_group(this.pubkey) }
        if(ecgroup == 0 ) {
            free()
            throw CryptoException("EC_KEY_get0_group error") 
        }

        let ctx: CPointer<BN_CTX> = bnCtxNew()
        let x: CPointer<BIGNUM> = bnNew()
        let y: CPointer<BIGNUM> = bnNew()
        let z: CPointer<BIGNUM> = bnNew()
        let ret: Int32 = unsafe { EC_POINT_get_Jprojective_coordinates_GFp(ecgroup, ecpoint, x, y, z, ctx) }
        if(ret != 1) {
            bnFree(x)
            bnFree(y)
            bnFree(z)
            bnCtxFree(ctx)
            throw CryptoException("EC_POINT_get_affine_coordinates error") 
        }
        return (bnToArray(x), bnToArray(y), bnToArray(z))
    }

    public func getPublicKey(): Array<UInt8> {
        let keyPair: UInt64 = unsafe { EC_KEY_dup(this.pubkey)}
        if(keyPair == 0) {
            free()
            throw CryptoException("EVP_PKEY_get0_EC_KEY error")
        }
        let ecpoint: UInt64 = unsafe { EC_KEY_get0_public_key(this.pubkey) }
        if(ecpoint == 0 ) {
            free()
            throw CryptoException("EC_KEY_get0_public_key error") 
        }
        let pointConversion: Int32 = unsafe { EC_KEY_get_conv_form(this.pubkey) }
        let ecgroup: UInt64 = unsafe { EC_KEY_get0_group(this.pubkey) }
        let buf: Array<UInt8> = Array<UInt8>(1024, repeat: 0)
        let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(buf) }
        let ret: Int32 = unsafe { EC_POINT_point2oct(ecgroup, ecpoint, pointConversion, p.pointer, Int32(buf.size), 0)}
        unsafe { releaseArrayRawData(p) }
        return buf.slice(0, Int64(ret))
    }

    func getPublicKeyPoint(): UInt64 {
        return unsafe { EC_KEY_get0_public_key(this.pubkey) }
    }

    public func getCurveName(): CurvesId {
        let group: UInt64 = unsafe { EC_KEY_get0_group(this.pubkey) }
        let nid: Int32 = unsafe { EC_GROUP_get_curve_name(group) }
        return getCurveName(nid)
    }
}
