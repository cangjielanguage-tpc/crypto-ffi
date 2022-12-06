#include <stdio.h>
#include <openssl/dsa.h>
#include <openssl/objects.h>
#include "dsa.h"
#include <openssl/pem.h>

int DSA_sign_c(int type, const unsigned char *dgst,
            unsigned char *sig, unsigned int *siglen, uint64_t dsa)
{   
    return DSA_sign(type, dgst, strlen((char*)dgst),
        sig, siglen, (DSA *)dsa);
}

int DSA_size_c(const uint64_t dsa) {
    return DSA_size((DSA *)dsa);
}

int DSA_verify_c(int type, const unsigned char *dgst, int dgst_len, 
                const unsigned char *sigbuf, int siglen, uint64_t dsa)
{   
   
    return DSA_verify(type, dgst, dgst_len, sigbuf, siglen, (DSA *)dsa);
   
}

void DSA_free_c(uint64_t r) {
    return DSA_free((DSA *)r);
}

uint64_t DSA_new_c(void) {
    DSA *dsa = DSA_new();
    return (uint64_t)dsa;
}

uint64_t DSA_do_sign_c(const unsigned char *dgst, int dlen, const char *pri_key_fn, _Bool print)
{   
    DSA *prikey = DSA_new();
    DSA_SIG *s;
    BIO *priio = NULL;
    uint64_t ret = 0;

    priio = BIO_new_file(pri_key_fn, "rb");
    prikey = PEM_read_bio_DSAPrivateKey(priio, &prikey, NULL, NULL);
    if(prikey == NULL) {
        ret = 0;
        return ret;
    }
    if(print) {
        DSA_print_fp(stdout, prikey, 0);
    }
    s = DSA_do_sign(dgst, dlen, prikey);
    BIO_free(priio);
    DSA_free(prikey);
    return (uint64_t)s;
}

int DSA_do_verify_c(const unsigned char *dgst, int dgst_len, uint64_t sig, const char *pub_key_fn, _Bool print)
{
    DSA *pubkey = DSA_new();
    BIO *pubio = NULL;
    int ret = 0;
    pubio = BIO_new_file(pub_key_fn, "rb");
    pubkey = PEM_read_bio_DSA_PUBKEY(pubio, &pubkey, NULL, NULL);
    if(print) {
        DSA_print_fp(stdout, pubkey, 0);
    }
    ret = DSA_do_verify(dgst, dgst_len, (DSA_SIG *)sig, pubkey);
    if(ret != 1)
    {
        ret = 0;
        DSA_free(pubkey);
        return ret;
    }
    DSA_free(pubkey);
    BIO_free(pubio);
    return ret;
}

int DSA_print_fp_c(const uint64_t dsa) {
    return DSA_print_fp(stdout, (DSA *)dsa, 0);
}

int PEM_write_bio_DSAPublicKey_c(const char *pub_key_fn, uint64_t p_dsa, _Bool print) {
    if(print) {
        DSA_print_fp(stdout, (DSA *)p_dsa, 0);
    }
    BIO *out = NULL;   
    out = BIO_new_file(pub_key_fn, "w");
    int ret = PEM_write_bio_DSA_PUBKEY(out, (DSA *)p_dsa);
    BIO_flush(out);
    BIO_free(out);
    return ret;
}
int PEM_write_bio_DSAPrivateKey_c(const char *pub_key_fn, uint64_t p_dsa, _Bool print) {   
    if(print) {
        DSA_print_fp(stdout, (DSA *)p_dsa, 0);
    }
    BIO *out = NULL;
    out = BIO_new_file(pub_key_fn, "w");
    int ret = PEM_write_bio_DSAPrivateKey(out, (DSA *)p_dsa, NULL, NULL, 0, NULL, NULL);
    BIO_flush(out);
    BIO_free(out);
    return ret;
}
int PEM_write_bio_DSAparams_c(const char *pub_key_fn, uint64_t p_dsa, _Bool print) {
    if(print) {
        DSA_print_fp(stdout, (DSA *)p_dsa, 0);
    }
    BIO *out = NULL;
    out = BIO_new_file(pub_key_fn, "w");
    int ret = PEM_write_bio_DSAparams(out, (DSA *)p_dsa);
    BIO_flush(out);
    BIO_free(out);
    return ret;
}

uint64_t PEM_read_bio_DSAPrivateKey_c(const char *pri_key_fn, _Bool print)
{   
    DSA *prikey = DSA_new();
    BIO *priio = NULL;
    priio = BIO_new_file(pri_key_fn, "rb");
    prikey = PEM_read_bio_DSAPrivateKey(priio, &prikey, NULL, NULL);
    if(print) {
        DSA_print_fp(stdout, prikey, 0);
    }
    BIO_free(priio);
    return (uint64_t)prikey;
}

uint64_t PEM_read_bio_DSA_PUBKEY_c( const char *pub_key_fn, _Bool print)
{
    DSA *pubkey = DSA_new();
    BIO *pubio = NULL;
    pubio = BIO_new_file(pub_key_fn, "rb");
    pubkey = PEM_read_bio_DSA_PUBKEY(pubio, &pubkey, NULL, NULL);
    if(print) {
        DSA_print_fp(stdout, pubkey, 0);
    }
    BIO_free(pubio);
    return pubkey;
}

unsigned char *sign_string_calloc_c(uint64_t dsa) {
    unsigned char* sign_string;
    sign_string = (unsigned char*)calloc(DSA_size((DSA *)dsa), sizeof(unsigned char));   
    return sign_string;
}
int DSA_generate_key_c(uint64_t dsa) {
    return DSA_generate_key((DSA *)dsa);
}
int DSA_generate_parameters_ex_c(uint64_t dsa, int bits) {
    return DSA_generate_parameters_ex((DSA *)dsa, bits, NULL, 0, NULL, NULL, NULL);
}
