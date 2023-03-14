/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2022. All rights resvered.
 * Description: openssl ec.c for Cangjie API
 */
#include <stdio.h>
#include <string.h>
#include <openssl/ec.h>
#include <openssl/objects.h>
#include <openssl/bn.h>
#include <openssl/pem.h>
#include "ec.h"

EC_KEY *EC_KEY_new_c(void)
{
    EC_KEY *key = EC_KEY_new();
    return key;
}

EC_POINT *EC_POINT_new_c(EC_GROUP *group)
{
    EC_POINT *pubkey;
    pubkey = EC_POINT_new(group);
    return pubkey;
}

EC_GROUP *EC_GROUP_new_c()
{
    const EC_METHOD *meth = EC_GFp_simple_method();
    EC_GROUP *group = EC_GROUP_new(meth);
    return group;
}

size_t EC_get_builtin_curves_c(EC_builtin_curve *r, size_t nitems)
{
    return EC_get_builtin_curves(r, nitems);
}

EC_builtin_curve *curves_malloc(size_t crv_len)
{
    if (crv_len == 0) {
        return NULL;
    }
    EC_builtin_curve *curves = (EC_builtin_curve *)malloc(sizeof(EC_builtin_curve) * crv_len);
    return curves;
}

EC_GROUP *EC_GROUP_new_by_curve_name_c(int nid)
{
    return EC_GROUP_new_by_curve_name(nid);
}

int EC_KEY_set_group_c(EC_KEY *key, EC_GROUP *group)
{
    return EC_KEY_set_group(key, group);
}

int EC_KEY_generate_key_c(EC_KEY *ecKey)
{
    return EC_KEY_generate_key(ecKey);
}

int EC_KEY_check_key_c(EC_KEY *ecKey)
{
    return EC_KEY_check_key(ecKey);
}

int ECDSA_size_c(EC_KEY *ec)
{
    return ECDSA_size(ec);
}

unsigned char *sign_malloc_c(uint32_t size)
{
    if (size == 0) {
        return NULL;
    }
    unsigned char *signature = (unsigned char *)malloc(size);
    return signature;
}

int ECDSA_sign_c(int type, const unsigned char *dgst, unsigned char *sig, unsigned int *siglen, EC_KEY *ecKey)
{
    return ECDSA_sign(type, dgst, strlen((char *)dgst), sig, siglen, ecKey);
}

int ECDSA_verify_c(int type, const unsigned char *dgst, const unsigned char *sig, int siglen, EC_KEY *ecKey)
{
    return ECDSA_verify(type, dgst, strlen((char *)dgst), sig, siglen, ecKey);
}

int ECDH_compute_key_c(char *out, size_t outlen, EC_POINT *pub_key, EC_KEY *ecKey)
{
    return ECDH_compute_key(out, outlen, pub_key, ecKey, NULL);
}

void EC_KEY_free_c(EC_KEY *key)
{
    if (key == NULL) {
        return;
    }
    EC_KEY_free(key);
}

void EC_POINT_free_c(EC_POINT *point)
{
    if (point == NULL) {
        return;
    }
    EC_POINT_free(point);
}

void EC_GROUP_free_c(EC_GROUP *group)
{
    if (group == NULL) {
        return;
    }
    EC_GROUP_free(group);
}

const EC_POINT *EC_KEY_get0_public_key_c(EC_KEY *key)
{
    return EC_KEY_get0_public_key(key);
}

const BIGNUM *EC_KEY_get0_private_key_c(EC_KEY *key)
{
    return EC_KEY_get0_private_key(key);
}

int ECParameters_print_c(EC_KEY *key)
{
    return ECParameters_print_fp(stdout, key);
}

int EC_KEY_print_c(EC_KEY *key)
{
    return EC_KEY_print_fp(stdout, key, 0);
}

int PEM_write_bio_EC_PUBKEY_c(const char *pub_key_fn, EC_KEY *ecKey)
{
    BIO *out = NULL;
    out = BIO_new_file(pub_key_fn, "wb+");
    int ret = PEM_write_bio_EC_PUBKEY(out, ecKey);
    (void)BIO_flush(out);
    BIO_free(out);
    return ret;
}

int PEM_write_bio_ECPrivateKey_c(const char *pri_key_fn, EC_KEY *ecKey)
{
    BIO *out = NULL;
    out = BIO_new_file(pri_key_fn, "wb+");
    int ret = PEM_write_bio_ECPrivateKey(out, ecKey, NULL, NULL, 0, NULL, NULL);
    (void)BIO_flush(out);
    BIO_free(out);
    return ret;
}

int PEM_write_bio_ECParams_c(const char *para_key_fn, EC_GROUP *ecGroup)
{
    BIO *out = NULL;
    out = BIO_new_file(para_key_fn, "wb+");
    int ret = PEM_write_bio_ECPKParameters(out, ecGroup);
    (void)BIO_flush(out);
    BIO_free(out);
    return ret;
}

EC_KEY *PEM_read_bio_ECPrivateKey_c(const char *pri_key_fn)
{
    EC_KEY *prikey = EC_KEY_new();
    BIO *priio = NULL;
    priio = BIO_new_file(pri_key_fn, "rb");
    prikey = PEM_read_bio_ECPrivateKey(priio, &prikey, NULL, NULL);
    BIO_free(priio);
    return prikey;
}

EC_KEY *PEM_read_bio_EC_PUBKEY_c(const char *pub_key_fn)
{
    EC_KEY *pubkey = EC_KEY_new();
    BIO *priio = NULL;
    priio = BIO_new_file(pub_key_fn, "rb");
    pubkey = PEM_read_bio_EC_PUBKEY(priio, &pubkey, NULL, NULL);
    BIO_free(priio);
    return pubkey;
}

EC_GROUP *PEM_read_bio_ECPKParameters_c(const char *para_key_fn)
{
    const EC_METHOD *meth = EC_GFp_simple_method();
    EC_GROUP *parakey = EC_GROUP_new(meth);
    BIO *priio = NULL;
    priio = BIO_new_file(para_key_fn, "rb");
    parakey = PEM_read_bio_ECPKParameters(priio, &parakey, NULL, NULL);
    BIO_free(priio);
    return parakey;
}

EC_KEY *EC_KEY_new_by_curve_name_c(int nid)
{
    EC_KEY *key = EC_KEY_new();
    key = EC_KEY_new_by_curve_name(nid);
    return key;
}

const EC_GROUP *EC_KEY_get0_group_c(EC_KEY *key)
{
    const EC_GROUP *group;
    group = EC_KEY_get0_group(key);
    return group;
}
