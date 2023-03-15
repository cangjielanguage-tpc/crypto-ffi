/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2022. All rights resvered.
 * Description: openssl dh.c for Cangjie API
 */
#include <stdio.h>
#include "dh.h"
#include <openssl/pem.h>
#include <openssl/bn.h>

DH *DH_new_c(void)
{
    DH *dh = DH_new();
    return dh;
}

void DH_free_c(DH *r)
{
    if (r == NULL) {
        return;
    }
    DH_free(r);
}

int DH_size_c(const DH *dh)
{
    return DH_size(dh);
}

int DH_generate_parameters_ex_c(DH *ret, int prime_len, int generator)
{
    return DH_generate_parameters_ex(ret, prime_len, generator, NULL);
}

int DH_check_c(const DH *dh, int ret)
{
    return DH_check(dh, &ret);
}

int DH_generate_key_c(DH *dh)
{
    return DH_generate_key(dh);
}

int DH_check_pub_key_c(const DH *dh, const BIGNUM *pub_key, int ret)
{
    return DH_check_pub_key(dh, pub_key, &ret);
}

int DH_compute_key_c(unsigned char *key, const BIGNUM *pub_key, DH *dh)
{
    return DH_compute_key(key, pub_key, dh);
}

int DH_compute_key_padded_c(unsigned char *key, const BIGNUM *pub_key, DH *dh)
{
    return DH_compute_key_padded(key, pub_key, dh);
}

int DHparams_print_c(const DH *x)
{
    BIO *b;
    b = BIO_new(BIO_s_file());
    BIO_set_fp(b, stdout, BIO_NOCLOSE);
    int ret = DHparams_print(b, x);
    BIO_free(b);
    return ret;
}

const BIGNUM *DH_get0_p_c(const DH *dh)
{
    const BIGNUM *p;
    p = DH_get0_p(dh);
    return p;
}

const BIGNUM *DH_get0_q_c(const DH *dh)
{
    const BIGNUM *q;
    q = DH_get0_q(dh);
    return q;
}

const BIGNUM *DH_get0_g_c(const DH *dh)
{
    const BIGNUM *g;
    g = DH_get0_g(dh);
    return g;
}

const BIGNUM *DH_get0_priv_key_c(const DH *dh)
{
    const BIGNUM *key;
    key = DH_get0_priv_key(dh);
    return key;
}

const BIGNUM *DH_get0_pub_key_c(const DH *dh)
{
    const BIGNUM *key;
    key = DH_get0_pub_key(dh);
    return key;
}

int DH_set0_pqg_c(DH *dh, BIGNUM *p, BIGNUM *q, BIGNUM *g)
{
    return DH_set0_pqg(dh, p, q, g);
}

int DH_set0_key_c(DH *dh, BIGNUM *pub_key, BIGNUM *priv_key)
{
    return DH_set0_key(dh, pub_key, priv_key);
}

int PEM_write_bio_DHparams_c(const char *params_fn, char *fn_type, DH *x)
{
    BIO *out = NULL;
    out = BIO_new_file(params_fn, fn_type);
    int ret = PEM_write_bio_DHparams(out, x);
    (void)BIO_flush(out);
    BIO_free(out);
    return ret;
}

DH *PEM_read_bio_DHparams_c(const char *params_fn, char *fn_type)
{
    DH *dh = DH_new();
    BIO *out = NULL;
    out = BIO_new_file(params_fn, fn_type);
    dh = PEM_read_bio_DHparams(out, &dh, NULL, NULL);
    BIO_free(out);
    return dh;
}