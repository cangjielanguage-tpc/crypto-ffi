// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import dhcj.*
from cryptocj import bignumcj.*
from encoding import base64.*
main() {  
    var dh_A: DH = dhNew()
    dhGenerateParameters(dh_A, 512, DH_GENERATOR_5)
    dhCheck(dh_A)
    dhGenerateKey(dh_A)
    var p: CPointer<BIGNUM> = dhGetP(dh_A)
    var g: CPointer<BIGNUM> = dhGetG(dh_A)
    var q_A: CPointer<BIGNUM> = dhGetQ(dh_A)
    var pub_key_A: CPointer<BIGNUM>  = dhGetPubKey(dh_A)
    var pri_key_A: CPointer<BIGNUM>  = dhGetPrivKey(dh_A)

    var q_B: CPointer<BIGNUM> = bnNew()
    //bnSetWord(q_B, 2039)
  
    var dh_B: DH = dhNew()
    dnSetPQG(dh_B, p, q_B, g) 
    dhSetKey(dh_B, pub_key_A, pri_key_A)
    var p_B: CPointer<BIGNUM> = dhGetP(dh_B)
    var g_B: CPointer<BIGNUM> = dhGetG(dh_B)
    var q_B_get: CPointer<BIGNUM> = dhGetQ(dh_B)
    var pub_key_B: CPointer<BIGNUM>  = dhGetPubKey(dh_B)
    var pri_key_B: CPointer<BIGNUM>  = dhGetPrivKey(dh_B)

    var key_A: SHAREMALLOC = SHAREMALLOC(dh_A)
    var key_B: SHAREMALLOC = SHAREMALLOC(dh_B)
    var (len1, sharekey_A) = dhComputeKey(key_A, pub_key_B, dh_A)
    var (len2, sharekey_B) = dhComputeKey(key_B, pub_key_A, dh_B)
    var (len11, sharekey_A1) = dhComputePaddeKey(key_A, pub_key_B, dh_A)
    var (len21, sharekey_B1) = dhComputePaddeKey(key_B, pub_key_A, dh_B)
    println(sharekey_A)
    println(sharekey_B)
    println(sharekey_A1)
    println(sharekey_B1)
    if(len1 != len2 || sharekey_A != sharekey_B || len11 != len21 || sharekey_A1 != sharekey_B1) {
       return -1
    }
    return 0 
}


