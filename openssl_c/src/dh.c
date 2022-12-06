#include <stdio.h>
#include "dh.h"
#include <openssl/pem.h>
#include <openssl/bn.h>

uint64_t DH_new_c(void) {
    DH *dh = DH_new();
    return (uint64_t)dh;
}

void DH_free_c(uint64_t r) {
    return DH_free((DH *)r);
}

int DH_size_c(const uint64_t dh) {
    return DH_size((DH *)dh);
}

int DH_generate_parameters_ex_c(uint64_t ret, int prime_len, int generator) {
    return DH_generate_parameters_ex((DH *)ret, prime_len, generator, NULL);
}

int DH_check_c(const uint64_t dh, int ret) {
    return DH_check((DH *)dh, &ret);
}

int DH_generate_key_c(uint64_t dh) {
    return DH_generate_key((DH *)dh);
}

int DH_check_pub_key_c(const uint64_t dh, const BIGNUM *pub_key, int ret) {
    return DH_check_pub_key((DH *)dh, pub_key, &ret);
}

int DH_compute_key_c(unsigned char *key, const BIGNUM *pub_key, uint64_t dh) {
    return DH_compute_key(key, pub_key, (DH *)dh);
}

int DH_compute_key_padded_c(unsigned char *key, const BIGNUM *pub_key, uint64_t dh) {
    return DH_compute_key_padded(key, pub_key, (DH *)dh);
}

int DHparams_print_c(const uint64_t x) {
    BIO *b;
    b = BIO_new(BIO_s_file());
    BIO_set_fp(b, stdout, BIO_NOCLOSE);
    int ret = DHparams_print(b, (DH *)x);
    BIO_free(b);
    return ret;
}

BIGNUM *DH_get0_p_c(const uint64_t dh) {
    BIGNUM *p;
    p = DH_get0_p((DH *)dh);
    return p;
}

BIGNUM *DH_get0_q_c(const uint64_t dh) {
    BIGNUM *q;
    q = DH_get0_q((DH *)dh);
    return q;
}

BIGNUM *DH_get0_g_c(const uint64_t dh) {
    BIGNUM *g;
    g = DH_get0_g((DH *)dh);
    return g;
}

BIGNUM *DH_get0_priv_key_c(const uint64_t dh) {
    BIGNUM *key;
    key = DH_get0_priv_key((DH *)dh);
    return key;
}

BIGNUM *DH_get0_pub_key_c(const uint64_t dh) {
    BIGNUM *key;
    key = DH_get0_pub_key((DH *)dh);
    return key;
}

int DH_set0_pqg_c(uint64_t dh, BIGNUM *p, BIGNUM *q, BIGNUM *g) {
    return DH_set0_pqg((DH *)dh, p, q, g);
}

int DH_set0_key_c(uint64_t dh, BIGNUM *pub_key, BIGNUM *priv_key) {
    return DH_set0_key((DH *)dh, pub_key, priv_key);
}

int PEM_write_bio_DHparams_c(const char *params_fn, char *fn_type, uint64_t x) {
    BIO *out = NULL;
    out = BIO_new_file(params_fn, fn_type);
    int ret = PEM_write_bio_DHparams(out, (DSA *)x);
    BIO_flush(out);
    BIO_free(out);
    return ret;
}

uint64_t PEM_read_bio_DHparams_c(const char *params_fn, char *fn_type)
{
    DH *dh = DH_new();
    BIO *out = NULL;
    out = BIO_new_file(params_fn, fn_type);
    dh = PEM_read_bio_DHparams(out, &dh, NULL, NULL);
    BIO_free(out);
    return dh;
}
unsigned char *sharekey_calloc_c(uint64_t dh) {
    unsigned char* sharekey;
    sharekey = (unsigned char*)calloc(DH_size((DH *)dh), sizeof(unsigned char));   
    return sharekey;
}