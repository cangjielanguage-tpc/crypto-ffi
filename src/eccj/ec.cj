/**
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is ecc.
 */
package eccj

from cryptocj import utils.*
from cryptocj import bignumcj.*

/**
 * elliptic curve
 *
 * @since 0.34.3
 */
public enum CurvesId {
    | NID_secp112r1
    | NID_secp112r2
    | NID_secp128r1
    | NID_secp128r2
    | NID_secp160k1
    | NID_secp160r1
    | NID_secp160r2
    | NID_secp192k1
    | NID_secp224k1
    | NID_secp224r1
    | NID_secp256k1
    | NID_secp384r1
    | NID_secp521r1
    /* X9.62 curves */
    | NID_X9_62_prime192v1
    | NID_X9_62_prime192v2
    | NID_X9_62_prime192v3
    | NID_X9_62_prime239v1
    | NID_X9_62_prime239v2
    | NID_X9_62_prime239v3
    | NID_X9_62_prime256v1
    /* characteristic two field curves */
    /* NIST/SECG curves */
    | NID_sect113r1
    | NID_sect113r2
    | NID_sect131r1
    | NID_sect131r2
    | NID_sect163k1
    | NID_sect163r1
    | NID_sect163r2
    | NID_sect193r1
    | NID_sect193r2
    | NID_sect233k1
    | NID_sect233r1
    | NID_sect239k1
    | NID_sect283k1
    | NID_sect283r1
    | NID_sect409k1
    | NID_sect409r1
    | NID_sect571k1
    | NID_sect571r1
    /* X9.62 curves */
    | NID_X9_62_c2pnb163v1
    | NID_X9_62_c2pnb163v2
    | NID_X9_62_c2pnb163v3
    | NID_X9_62_c2pnb176v1
    | NID_X9_62_c2tnb191v1
    | NID_X9_62_c2tnb191v2
    | NID_X9_62_c2tnb191v3
    | NID_X9_62_c2pnb208w1
    | NID_X9_62_c2tnb239v1
    | NID_X9_62_c2tnb239v2
    | NID_X9_62_c2tnb239v3
    | NID_X9_62_c2pnb272w1
    | NID_X9_62_c2pnb304w1
    | NID_X9_62_c2tnb359v1
    | NID_X9_62_c2pnb368w1
    | NID_X9_62_c2tnb431r1
    /*
     * the WAP/WTLS curves [unlike SECG, spec has its own OIDs for curves
     * from X9.62]
     */
    | NID_wap_wsg_idm_ecid_wtls1
    | NID_wap_wsg_idm_ecid_wtls3
    | NID_wap_wsg_idm_ecid_wtls4
    | NID_wap_wsg_idm_ecid_wtls5
    | NID_wap_wsg_idm_ecid_wtls6
    | NID_wap_wsg_idm_ecid_wtls7
    | NID_wap_wsg_idm_ecid_wtls8
    | NID_wap_wsg_idm_ecid_wtls9
    | NID_wap_wsg_idm_ecid_wtls10
    | NID_wap_wsg_idm_ecid_wtls11
    | NID_wap_wsg_idm_ecid_wtls12
    /* IPSec curves */
    | NID_ipsec3
    | NID_ipsec4
    /* brainpool curves */
    | NID_brainpoolP160r1
    | NID_brainpoolP160t1
    | NID_brainpoolP192r1
    | NID_brainpoolP192t1
    | NID_brainpoolP224r1
    | NID_brainpoolP224t1
    | NID_brainpoolP256r1
    | NID_brainpoolP256t1
    | NID_brainpoolP320r1
    | NID_brainpoolP320t1
    | NID_brainpoolP384r1
    | NID_brainpoolP384t1
    | NID_brainpoolP512r1
    | NID_brainpoolP512t1
    /* SM2 curve */
    | NID_sm2

    /*
     * Get elliptic curve id
     *
     * @return Int32
     */
    public func getNum(): Int32 {
        match (this) {
            case NID_secp112r1 => 704
            case NID_secp112r2 => 705
            case NID_secp128r1 => 706
            case NID_secp128r2 => 707
            case NID_secp160k1 => 708
            case NID_secp160r1 => 709
            case NID_secp160r2 => 710
            case NID_secp192k1 => 711
            case NID_secp224k1 => 712
            case NID_secp224r1 => 713
            case NID_secp256k1 => 714
            case NID_secp384r1 => 715
            case NID_secp521r1 => 716
            case NID_X9_62_prime192v1 => 409
            case NID_X9_62_prime192v2 => 410
            case NID_X9_62_prime192v3 => 411
            case NID_X9_62_prime239v1 => 412
            case NID_X9_62_prime239v2 => 413
            case NID_X9_62_prime239v3 => 414
            case NID_X9_62_prime256v1 => 415
            case NID_sect113r1 => 717
            case NID_sect113r2 => 718
            case NID_sect131r1 => 719
            case NID_sect131r2 => 720
            case NID_sect163k1 => 721
            case NID_sect163r1 => 722
            case NID_sect163r2 => 723
            case NID_sect193r1 => 724
            case NID_sect193r2 => 725
            case NID_sect233k1 => 726
            case NID_sect233r1 => 727
            case NID_sect239k1 => 728
            case NID_sect283k1 => 729
            case NID_sect283r1 => 730
            case NID_sect409k1 => 731
            case NID_sect409r1 => 732
            case NID_sect571k1 => 733
            case NID_sect571r1 => 734
            case NID_X9_62_c2pnb163v1 => 684
            case NID_X9_62_c2pnb163v2 => 685
            case NID_X9_62_c2pnb163v3 => 686
            case NID_X9_62_c2pnb176v1 => 687
            case NID_X9_62_c2tnb191v1 => 688
            case NID_X9_62_c2tnb191v2 => 689
            case NID_X9_62_c2tnb191v3 => 690
            case NID_X9_62_c2pnb208w1 => 693
            case NID_X9_62_c2tnb239v1 => 694
            case NID_X9_62_c2tnb239v2 => 695
            case NID_X9_62_c2tnb239v3 => 696
            case NID_X9_62_c2pnb272w1 => 699
            case NID_X9_62_c2pnb304w1 => 700
            case NID_X9_62_c2tnb359v1 => 701
            case NID_X9_62_c2pnb368w1 => 702
            case NID_X9_62_c2tnb431r1 => 703
            case NID_wap_wsg_idm_ecid_wtls1 => 735
            case NID_wap_wsg_idm_ecid_wtls3 => 736
            case NID_wap_wsg_idm_ecid_wtls4 => 737
            case NID_wap_wsg_idm_ecid_wtls5 => 738
            case NID_wap_wsg_idm_ecid_wtls6 => 739
            case NID_wap_wsg_idm_ecid_wtls7 => 740
            case NID_wap_wsg_idm_ecid_wtls8 => 741
            case NID_wap_wsg_idm_ecid_wtls9 => 742
            case NID_wap_wsg_idm_ecid_wtls10 => 743
            case NID_wap_wsg_idm_ecid_wtls11 => 744
            case NID_wap_wsg_idm_ecid_wtls12 => 745
            case NID_ipsec3 => 749
            case NID_ipsec4 => 750
            case NID_brainpoolP160r1 => 921
            case NID_brainpoolP160t1 => 922
            case NID_brainpoolP192r1 => 923
            case NID_brainpoolP192t1 => 924
            case NID_brainpoolP224r1 => 925
            case NID_brainpoolP224t1 => 926
            case NID_brainpoolP256r1 => 927
            case NID_brainpoolP256t1 => 928
            case NID_brainpoolP320r1 => 929
            case NID_brainpoolP320t1 => 930
            case NID_brainpoolP384r1 => 931
            case NID_brainpoolP384t1 => 932
            case NID_brainpoolP512r1 => 933
            case NID_brainpoolP512t1 => 934
            case NID_sm2 => 1172
        }
    }
}

/**
 * ECC Key
 *
 * @since 0.34.3
 */
public class EC_KEY {
    var ecKey: UInt64 = 0

    /**
     * initialization EC_KEY
     *
     * @params key - EC_KEY value
     */
    public init(key: UInt64) {
        this.ecKey = key
    }

    /**
     * Get EC key value
     *
     * @return UInt64
     */
    public func getEcKey(): UInt64 {
        return this.ecKey
    }

    /*
     * free EC key value
     *
     * @return Unit
     */
    func free(): Unit {
        unsafe { EC_KEY_free_c(this.getEcKey()) }
        this.ecKey = 0
    }

    ~init() {
        unsafe { EC_KEY_free_c(ecKey) }
    }
}

/**
 * ECC public key
 *
 * @since 0.34.3
 */
public class EC_POINT {
    var ecPoint: UInt64

    /**
     * initialization EC_POINT
     *
     * @params point - EC_POINT value
     */
    public init(point: UInt64) {
        this.ecPoint = point
    }

    /**
     * Get ECC public key value
     *
     * @params key - EC_POINT value
     */
    public func getEcPoint(): UInt64 {
        return this.ecPoint
    }

    /*
     * free EC point value
     *
     * @return Unit
     */
    func free(): Unit {
        unsafe { EC_POINT_free_c(this.getEcPoint()) }
        this.ecPoint = 0
    }

    ~init() {
        unsafe { EC_POINT_free_c(ecPoint) }
    }
}

/**
 * ECC Key Parameters
 *
 * @since 0.34.3
 */
public class EC_GROUP {
    var ecGroup: UInt64

    /**
     * initialization EC_GROUP
     *
     * @params group - EC_GROUP value
     */
    public init(group: UInt64) {
        this.ecGroup = group
    }

    /**
     * Get ECC key parameters value
     *
     * @return UInt64
     */
    public func getEcGroup(): UInt64 {
        return this.ecGroup
    }

    /*
     * free group value
     *
     * @return Unit
     */
    func free(): Unit {
        unsafe { EC_GROUP_free_c(this.getEcGroup()) }
        this.ecGroup = 0
    }

    ~init() {
        unsafe { EC_GROUP_free_c(ecGroup) }
    }
}

/**
 * Allocate memory for signature values
 *
 * @since 0.34.3
 */
public class SIN_MALLOC {
    let str: Array<UInt8>

    /**
     * initialization SIN_MALLOC
     *
     * @params size - SIN_MALLOC value
     */
    public init(size: Int32) {
        this.str = Array<UInt8>(Int64(size), item: 0)
    }

    /**
     * Get signature value memory value
     *
     * @return Array<UInt8>
     */
    public func getSinMalloc(): Array<UInt8> {
        this.str
    }

}

/**
 * Signature value
 *
 * @since 0.34.3
 */
public class SINSTR {
    let str: Array<UInt8>
    let len: Int32

    /**
     * initialization SINSTR
     *
     * @params s - Signature value
     * @params l - Signature value length
     */
    public init(s: Array<UInt8>, l: Int32) {
        this.str = s
        this.len = l
    }

    /**
     * Get signature value
     *
     * @return Array<UInt8> - Signature value
     */
    public func getSinStr(): Array<UInt8> {
        this.str
    }

    /**
     * Get signature value length
     *
     * @return Int32 - Signature value length
     */
    public func getSinLen(): Int32 {
        this.len
    }
}

/**
 * Create an EC KEY structure
 *
 * @return EC_KEY
 */
public func ecKeyNew(): EC_KEY {
    let key = unsafe { EC_KEY_new_c() }

    // key = 0, malloc failed
    if (key == 0) {
        throw CryptoException("Error: ec_key new malloc failed")
    }

    return EC_KEY(key)
}

/**
 * Create an EC public structure
 *
 * @return EC_POINT
 */
public func ecPoint(group: EC_GROUP): EC_POINT {
    let point = unsafe { EC_POINT_new_c(group.getEcGroup()) }

    // point = 0, malloc failed
    if (point == 0) {
        group.free()
        throw CryptoException("Error: ec_point new malloc failed")
    }

    return EC_POINT(point)
}

/**
 * Create an EC parameter structure
 *
 * @return EC_GROUP
 */
public func ecGroup(): EC_GROUP {
    let group = unsafe { EC_GROUP_new_c() }

    // group = 0, malloc failed
    if (group == 0) {
        throw CryptoException("Error: ec_group new malloc failed")
    }

    return EC_GROUP(group)
}

/**
 * Creates a EC_GROUP object with a curve specified by a NID.
 *
 * @params nid - elliptic curve
 *
 * @return EC_GROUP - Key parameters
 */
public func ecGroupNewByCurveName(nid: CurvesId): EC_GROUP {
    let ret = unsafe { EC_GROUP_new_by_curve_name_c(nid.getNum()) }
    return EC_GROUP(ret)
}

/**
 * Sets the EC_GROUP of a EC_KEY object.
 *
 * @params key - EC_KEY
 * @params group - EC_GROUP
 *
 * @return Unit
 */
public func ecKeySetGroup(key: EC_KEY, group: EC_GROUP): Unit {
    let ret = unsafe { EC_KEY_set_group_c(key.getEcKey(), group.getEcGroup())}
    if(ret != 1) {
        throw CryptoException("Failed to set the EC_GROUP.")
    }
}

/**
 * Get the EC_GROUP of a EC_KEY object.
 *
 * @params key - EC_KEY
 *
 * @return EC_GROUP
 */
public func ecKeyGetGroup(key: EC_KEY): EC_GROUP {
    let ret = unsafe { EC_KEY_get0_group_c(key.getEcKey()) }
    return EC_GROUP(ret)
}

/**
 * Generate ECC public and private keys according to key parameters.
 *
 * @params key - EC_KEY
 *
 * @return Unit
 */
public func ecKeyGenerateKey(key: EC_KEY): Unit {
    let ret = unsafe { EC_KEY_generate_key_c(key.getEcKey()) }
    if(ret != 1) {
        throw CryptoException("Failed to generate ECC public and private keys according to key parameters.")
    }
}

/**
 * Verifies that a private and/or public key is valid.
 *
 * @params key - EC_KEY
 *
 * @return Unit
 */
public func ecKeyCheckKey(key: EC_KEY): Unit {
    let ret = unsafe { EC_KEY_check_key_c(key.getEcKey()) }
    if(ret != 1) {
        throw CryptoException("Invalid public and private key.")
    }
}

/**
 * Returns the maximum length of the signature.
 *
 * @params key - EC_KEY
 *
 * @return Int32
 */
public func ecdsaSize(eckey: EC_KEY): Int32 {
    let ret = unsafe { ECDSA_size_c(eckey.getEcKey()) }
    if (ret <= 0) {
        eckey.free()
        throw CryptoException("Invalid key size.")
    }
    return ret
}

/**
 * Computes ECDSA signature of a given hash value using the suppliedprivate key.
 *
 * @params dgst - Value to sign
 * @params sig - Allocating memory for signatures
 * @params eckey - EC_KEY
 *
 * @return SINSTR - Signature value and signature length
 */
public func ecdsaSign(dgst: Array<UInt8>, sig: SIN_MALLOC, eckey: EC_KEY): SINSTR {
    if(dgst.size <= 0) {
        throw CryptoException("The dgst cannot be empty!")
    }
    let (ret, sinStr, siglen) = ecdsaSignC(0, dgst, sig.getSinMalloc(), 0, eckey.getEcKey())
    if(ret != 1) {
        throw CryptoException("Sign error!")
    }
    return SINSTR(sinStr, Int32(siglen))
}

/**
 * Verifies that the given signature is valid ECDSA signature of the supplied hash value using the specified public key.
 *
 * @params dgst - Value to sign
 * @params sig - Allocating memory for signatures
 * @params eckey - EC_KEY
 *
 * @return Int32 - 1: success
 */
public func ecdsaVerify(dgst: Array<UInt8>, sig: SINSTR, eckey: EC_KEY): Int32 {
    if(dgst.size <= 0) {
        throw CryptoException(" The dgst cannot be empty!")
    }
    let ret = ecdsaVerifyC(0, dgst, sig.getSinStr(), sig.getSinLen(), eckey.getEcKey())
    if(ret != 1) {
        throw CryptoException("Verify error!")
    }
    println("Verify success!")
    return ret
}

/**
 * Get Public Key.
 *
 * @params key - EC_KEY
 *
 * @return EC_POINT
 */
public func ecKeyGet0PublicKey(key: EC_KEY): EC_POINT {
    let ret = unsafe { EC_KEY_get0_public_key_c(key.getEcKey()) }
    return EC_POINT(ret)
}

/**
 * Get private key.
 *
 * @params key - EC_KEY
 *
 * @return CPointer<BIGNUM>
 */
public func ecKeyGet0PrivateKey(key: EC_KEY): CPointer<BIGNUM> {
    return unsafe { EC_KEY_get0_private_key_c(key.getEcKey()) }
}

/**
 * Generate shared key.
 *
 * @params outlen - Shared key length
 * @params pub_key - EC_POINT
 * @params ecdh - EC_POINT
 *
 * @return Int32 - Shared key length
 *         Array<UInt8> - Shared key
 */
public func ecdhComputeKey(outlen: Int32, pub_key: EC_POINT, eckey: EC_KEY): (Int32, Array<UInt8>) {
    let out: Array<UInt8> = Array<UInt8>(Int64(outlen), item: 0)
    let (len, arr) = unsafe { ecdhComputeKeyC(out, outlen, pub_key.getEcPoint(), eckey.getEcKey()) }
    if(len == 0) {
       throw CryptoException("Failed to generate shared key")
    }
    return (len, arr)
}

/**
 * Frees a EC_KEY object.
 *
 * @params key - EC_KEY
 *
 * @return Unit
 */
public func ecKeyFree(key: EC_KEY): Unit {
        key.free()
}

/**
 * Prints out the ec parameters on human readable form.
 *
 * @params key - EC_KEY
 *
 * @return Unit
 */
public func ecParamstersPrint(key: EC_KEY): Unit {
    let ret = unsafe { ECParameters_print_c(key.getEcKey()) }
    if(ret != 1) {
        throw CryptoException("Failed to print ec parameters.")
    }
}

/**
 * Prints out the ec key on human readable form.
 *
 * @params key - EC_KEY
 *
 * @return Unit
 */
public func ecKeyPrint(key: EC_KEY): Unit {
    let ret = unsafe { EC_KEY_print_c(key.getEcKey()) }
    if(ret != 1) {
        throw CryptoException("Failed to print ec key.")
    }
}

/**
 * Output EC public key to pem file.
 *
 * @params pub_key_fn - file path
 * @params ecKey - EC_KEY
 *
 * @return Unit
 */
public func pemWriteEcPub(pub_key_fn: String, ecKey: EC_KEY): Unit {
    if(pub_key_fn.size <= 0) {
        throw CryptoException("Please provide the path of EC public key file!")
    }
    let endStr: String = pub_key_fn.substring(pub_key_fn.size - 4, 4)
    if(endStr != ".pem") {
        throw CryptoException("The end of the file name is .pem")
    }
    let ret = unsafe { PEM_write_bio_EC_PUBKEY_c(unsafe { LibC.mallocCString(pub_key_fn) }, ecKey.getEcKey())}
    if(ret != 1) {
        throw CryptoException("EC public key file generation failed!")
    }
}

/**
 * Output EC private key to pem file.
 *
 * @params pub_key_fn - file path
 * @params ecKey - EC_KEY
 *
 * @return Unit
 */
public func pemWriteEcPri(pri_key_fn: String, ecKey: EC_KEY): Unit {
    if(pri_key_fn.size <= 0) {
        throw CryptoException("Please provide the path of EC private key file!")
    }
    let endStr: String = pri_key_fn.substring(pri_key_fn.size - 4, 4)
    if(endStr != ".pem") {
        throw CryptoException("The end of the file name is .pem")
    }
    let ret = unsafe { PEM_write_bio_ECPrivateKey_c(unsafe { LibC.mallocCString(pri_key_fn) }, ecKey.getEcKey())}
    if(ret != 1) {
        throw CryptoException("EC private key file generation failed!")
    }
}

/**
 * Output EC parameter key to pem file.
 *
 * @params pub_key_fn - file path
 * @params ecKey - EC_GROUP
 *
 * @return Unit
 */
public func pemWriteEcPara(para_key_fn: String, ecGroup: EC_GROUP): Unit {
    if(para_key_fn.size <= 0) {
        throw CryptoException("Please provide the path of EC parameter key file!")
    }
    let endStr: String = para_key_fn.substring(para_key_fn.size - 4, 4)
    if(endStr != ".pem") {
        throw CryptoException("The end of the file name is .pem")
    }
    let ret = unsafe { PEM_write_bio_ECParams_c(unsafe { LibC.mallocCString(para_key_fn) }, ecGroup.getEcGroup())}
    if(ret != 1) {
        throw CryptoException("EC parameter key file generation failed!")
    }
}

/**
 * Read private key from pem file.
 *
 * @params pri_key_fn - file path
 *
 * @return EC_KEY
 */
public func pemReadEcPri(pri_key_fn: String): EC_KEY {
    if(pri_key_fn.size <= 0) {
        throw CryptoException("Please provide the path of EC private key file!")
    }
    let endStr: String = pri_key_fn.substring(pri_key_fn.size - 4, 4)
    if(endStr != ".pem") {
        throw CryptoException("The end of the file name is .pem")
    }
    let ret = unsafe { PEM_read_bio_ECPrivateKey_c(unsafe { LibC.mallocCString(pri_key_fn) })}
    if(ret == 0) {
        throw CryptoException("Read private failed!")
    }
    return EC_KEY(ret)
}

/**
 * Read public key from pem file.
 *
 * @params pri_key_fn - file path
 *
 * @return EC_KEY
 */
public func pemReadEcPub(pub_key_fn: String): EC_KEY {
    if(pub_key_fn.size <= 0) {
        throw CryptoException("Please provide the path of EC public key file!")
    }
    let endStr: String = pub_key_fn.substring(pub_key_fn.size - 4, 4)
    if(endStr != ".pem") {
        throw CryptoException("The end of the file name is .pem")
    }
    let ret = unsafe { PEM_read_bio_EC_PUBKEY_c(unsafe { LibC.mallocCString(pub_key_fn) })}
    if(ret == 0) {
        throw CryptoException("Read public failed!")
    }
    return EC_KEY(ret)
}

/**
 * Read parameter key from pem file.
 *
 * @params pri_key_fn - file path
 *
 * @return EC_KEY
 */
public func pemReadEcPara(para_key_fn: String): EC_GROUP {
    if(para_key_fn.size <= 0) {
        throw CryptoException("Please provide the path of EC parameter key file!")
    }
    let endStr: String = para_key_fn.substring(para_key_fn.size - 4, 4)
    if(endStr != ".pem") {
        throw CryptoException("The end of the file name is .pem")
    }
    let ret = unsafe { PEM_read_bio_ECPKParameters_c(unsafe { LibC.mallocCString(para_key_fn) })}
    return EC_GROUP(ret)
}

/**
 * Creates a new EC_KEY object using a named curve as underlying EC_GROUP object.
 *
 * @params nid - curve id
 *
 * @return EC_KEY
 */
public func ecKeyNewByCurveName(nid: CurvesId): EC_KEY {
    let ret = unsafe { EC_KEY_new_by_curve_name_c(nid.getNum()) }
    return EC_KEY(ret)
}

func ecdsaSignC(types: Int32, dgst: Array<UInt8>, sig: Array<UInt8>, siglen: UInt32, eckey: UInt64):  (Int32, Array<UInt8>, UInt32) {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(dgst) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(sig) }
    let ptr = unsafe { malloc(4) }
    let p2 = unsafe {CPointer<UInt32>(ptr)}
    unsafe { p2.write(UInt32(siglen))}
    var ret = unsafe { ECDSA_sign_c(types, p1.pointer, p3.pointer, p2, eckey) }
    var len = unsafe {p2.read()}
    var res: ArrayList<UInt8> = ArrayList<UInt8>(Int64(len))
    for(i in 0..Int64(len)) {
        let item = unsafe { p3.pointer.read(i) }
        res.append(item)
    }
    unsafe {
        releaseArrayRawData(p1)
        releaseArrayRawData(p3)
    }
    return (ret, res.toArray(), len)
}

func ecdsaVerifyC(types: Int32, dgst: Array<UInt8>, sig: Array<UInt8>, siglen: Int32, eckey: UInt64): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(dgst) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(sig) }
    var ret = unsafe { ECDSA_verify_c(types, p1.pointer, p2.pointer, siglen, eckey) }
    unsafe {
        releaseArrayRawData(p1)
        releaseArrayRawData(p2)
    }
    return ret
}

func ecdhComputeKeyC(out: Array<UInt8>, outlen: Int32, pub_key: UInt64, ecdh: UInt64): (Int32, Array<UInt8>) {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(out) }
    var ret = unsafe { ECDH_compute_key_c(p.pointer, outlen, pub_key, ecdh) }
    let len: Int64 = Int64(ret)
    var shareKey: Array<UInt8> = p.array.slice(0, len)
    unsafe {
        releaseArrayRawData(p)
    }
    return (ret, shareKey)
}