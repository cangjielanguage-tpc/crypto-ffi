/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2022. All rights resvered.
 * Description: openssl rsa.c for Cangjie API
 */
#include <stdio.h>
#include <openssl/rsa.h>
#include <openssl/objects.h>
#include <openssl/pem.h>
#include <openssl/bn.h>
#include "rsa.h"

RSA *RSA_new_c(void)
{
    RSA *rsa = RSA_new();
    return rsa;
}

void RSA_free_c(RSA *r)
{
    if (r == NULL) {
        return;
    }
    RSA_free(r);
}

int RSA_size_c(const RSA *r)
{
    return RSA_size(r);
}

int RSA_generate_key_ex_c(RSA *rsa, int bits)
{
    uint64_t e = RSA_3;
    BIGNUM *bne = BN_new();
    BN_set_word(bne, e);
    return RSA_generate_key_ex(rsa, bits, bne, NULL);
}

int RSA_check_key_c(const RSA *key)
{
    return RSA_check_key(key);
}

int RSA_public_encrypt_c(int flen, const unsigned char *from, unsigned char *to,
                         RSA *rsa, int padding)
{
    return RSA_public_encrypt(flen, from, to, rsa, padding);
}

int RSA_private_encrypt_c(int flen, const unsigned char *from,
                          unsigned char *to, RSA *rsa, int padding)
{
    return RSA_private_encrypt(flen, from, to, rsa, padding);
}

int RSA_private_decrypt_c(int flen, const unsigned char *from,
                          unsigned char *to, RSA *rsa, int padding)
{
    return RSA_private_decrypt(flen, from, to, rsa, padding);
}

int RSA_public_decrypt_c(int flen, const unsigned char *from, unsigned char *to,
                         RSA *rsa, int padding)
{
    return RSA_public_decrypt(flen, from, to, rsa, padding);
}

int RSA_sign_c(int type, const unsigned char *m, unsigned int m_len,
               unsigned char *sigret, unsigned int *siglen, RSA *rsa)
{
    return RSA_sign(type, m, m_len, sigret, siglen, rsa);
}

int RSA_verify_c(int type, const unsigned char *m, unsigned int m_len,
                 const unsigned char *sigbuf, unsigned int siglen, RSA *rsa)
{
    return RSA_verify(type, m, m_len, sigbuf, siglen, rsa);
}

int PEM_write_bio_RSA_PUBKEY_c(const char *pub_key_fn, RSA *p_rsa, _Bool print, int format)
{
    if (print) {
        RSA_print_fp(stdout, p_rsa, 0);
    }
    BIO *out = NULL;
    out = BIO_new_file(pub_key_fn, "w");
    int ret;
    if (format == 1) {
        ret = PEM_write_bio_RSAPublicKey(out, p_rsa);
    } else {
        ret = PEM_write_bio_RSA_PUBKEY(out, p_rsa);
    }

    (void)BIO_flush(out);
    BIO_free_all(out);
    return ret;
}

int PEM_write_bio_RSAPrivateKey_c(const char *pub_key_fn, RSA *p_rsa, _Bool print)
{
    if (print) {
        RSA_print_fp(stdout, p_rsa, 0);
    }
    BIO *out = NULL;
    out = BIO_new_file(pub_key_fn, "w");
    int ret = PEM_write_bio_RSAPrivateKey(out, p_rsa, NULL, NULL, 0, NULL, NULL);
    (void)BIO_flush(out);
    BIO_free_all(out);
    return ret;
}

RSA *PEM_read_bio_RSAPrivateKey_c(const char *pri_key_fn, _Bool print)
{
    printf("pri_key_fn = %s\n", pri_key_fn);
    RSA *prikey = RSA_new();
    BIO *priio = NULL;
    priio = BIO_new_file(pri_key_fn, "rb");
    prikey = PEM_read_bio_RSAPrivateKey(priio, &prikey, NULL, NULL);
    if (print) {
        RSA_print_fp(stdout, prikey, 0);
    }
    BIO_free_all(priio);
    return prikey;
}

RSA *PEM_read_bio_RSA_PUBKEY_c(const char *pub_key_fn, _Bool print, int format)
{
    RSA *pubkey = RSA_new();
    BIO *pubio = NULL;
    pubio = BIO_new_file(pub_key_fn, "rb");
    if (format == 1) {
        pubkey = PEM_read_bio_RSAPublicKey(pubio, &pubkey, NULL, NULL);
    } else {
        pubkey = PEM_read_bio_RSA_PUBKEY(pubio, &pubkey, NULL, NULL);
    }

    if (print) {
        RSA_print_fp(stdout, pubkey, 0);
    }
    BIO_free_all(pubio);
    return pubkey;
}