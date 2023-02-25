/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2022. All rights resvered.
 * Description: openssl ec.h for Cangjie API
 */
#ifndef CRYPTOCJ_EC_H
#define CRYPTOCJ_EC_H

#include <stdint.h>
#include <stdlib.h>
#include <stdbool.h>

EC_KEY *EC_KEY_new_c(void);
EC_POINT *EC_POINT_new_c(EC_GROUP *group);
EC_GROUP *EC_GROUP_new_c();
EC_builtin_curve *curves_malloc(size_t crv_len);
size_t EC_get_builtin_curves_c(EC_builtin_curve *r, size_t nitems);
EC_GROUP *EC_GROUP_new_by_curve_name_c(int nid);
int EC_KEY_set_group_c(EC_KEY *key, EC_GROUP *group);
int EC_KEY_generate_key_c(EC_KEY *key);
int EC_KEY_check_key_c(EC_KEY *key);
int ECDSA_size_c(EC_KEY *eckey);
unsigned char *sign_malloc_c(uint32_t size);
int ECDSA_sign_c(int type, const unsigned char *dgst, unsigned char *sig,
                 unsigned int *siglen, EC_KEY *eckey);
int ECDSA_verify_c(int type, const unsigned char *dgst,
                   const unsigned char *sig,
                   int siglen, EC_KEY *eckey);
const EC_POINT *EC_KEY_get0_public_key_c(EC_KEY *key);
int ECDH_compute_key_c(char *out, size_t outlen,
                       EC_POINT *pub_key,
                       EC_KEY *ecKey);

void EC_KEY_free_c(EC_KEY *key);
void EC_POINT_free_c(EC_POINT *point);
void EC_GROUP_free_c(EC_GROUP *group);
const BIGNUM *EC_KEY_get0_private_key_c(EC_KEY *key);
int ECParameters_print_c(EC_KEY *key);
int EC_KEY_print_c(EC_KEY *key);
int PEM_write_bio_EC_PUBKEY_c(const char *pub_key_fn, EC_KEY *ecKey);
int PEM_write_bio_ECPrivateKey_c(const char *pri_key_fn, EC_KEY *ecKey);
int PEM_write_bio_ECParams_c(const char *para_key_fn, EC_GROUP *ecGroup);
EC_KEY *PEM_read_bio_ECPrivateKey_c(const char *pri_key_fn);
EC_KEY *PEM_read_bio_EC_PUBKEY_c(const char *pub_key_fn);
EC_GROUP *PEM_read_bio_ECPKParameters_c(const char *para_key_fn);
EC_KEY *EC_KEY_new_by_curve_name_c(int nid);
const EC_GROUP *EC_KEY_get0_group_c(EC_KEY *key);

#endif