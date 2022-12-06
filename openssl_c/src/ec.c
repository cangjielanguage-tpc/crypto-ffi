#include <stdio.h>
#include <openssl/ec.h>
#include <openssl/objects.h>
#include <openssl/bn.h>
#include <openssl/pem.h>
#include "ec.h"

uint64_t EC_KEY_new_c(void)
{   
    EC_KEY *key = EC_KEY_new();
    return (uint64_t)key;
}
uint64_t EC_POINT_c()
{   
    EC_POINT *pubkey;
    return (uint64_t)pubkey;
}
uint64_t EC_GROUP_c()
{   
    EC_POINT *group;
    return (uint64_t)group;
}
uint64_t EC_builtin_curve_c()
{   
    EC_builtin_curve *curves;
    return (uint64_t)curves;
}
size_t EC_get_builtin_curves_c(uint64_t r, size_t nitems)
{   
    return EC_get_builtin_curves(r, nitems);
}
uint64_t curves_malloc(size_t crv_len)
{   
    uint64_t curves = (EC_builtin_curve *)malloc(sizeof(EC_builtin_curve) * crv_len);
    return curves;
}
uint64_t EC_GROUP_new_by_curve_name_c(int nid)
{   
    return (EC_GROUP *)EC_GROUP_new_by_curve_name(nid);
}
int EC_KEY_set_group_c(uint64_t key, uint64_t group)
{
    return EC_KEY_set_group((EC_KEY *)key, (EC_GROUP *)group);
}
int EC_KEY_generate_key_c(uint64_t eckey)
{
    return EC_KEY_generate_key((EC_KEY *)eckey);
}
int EC_KEY_check_key_c(uint64_t eckey)
{
    return EC_KEY_check_key((EC_KEY *)eckey);
}
int ECDSA_size_c(uint64_t ec)
{
    return ECDSA_size((EC_KEY *)ec);
}
unsigned char *sign_malloc_c(int size) {
    unsigned char * signature = (unsigned char*)malloc(size);
    return signature;
}
int ECDSA_sign_c(int type, const unsigned char *dgst, unsigned char *sig, unsigned int *siglen, uint64_t eckey)
{   
    return ECDSA_sign(type, dgst, strlen((char*)dgst), sig, siglen, (EC_KEY *)eckey);
}
int ECDSA_verify_c(int type, const unsigned char *dgst, const unsigned char *sig, int siglen, uint64_t eckey){
    return ECDSA_verify(type, dgst, strlen((char*)dgst), sig, siglen, (EC_KEY *)eckey);
}

int ECDH_compute_key_c(char *out, size_t outlen, uint64_t pub_key, uint64_t eckey) {
    return ECDH_compute_key(out, outlen, pub_key, eckey, NULL);      
}
void EC_KEY_free_c(uint64_t key) {
    return EC_KEY_free((EC_KEY *)key);
}
void EC_POINT_free_c(uint64_t point) {
    return EC_POINT_free((EC_POINT *)point);
}
uint64_t EC_KEY_get0_public_key_c(uint64_t key)
{
    return (EC_POINT *)EC_KEY_get0_public_key((EC_KEY *)key);
}
BIGNUM *EC_KEY_get0_private_key_c(uint64_t key) {
    return EC_KEY_get0_private_key((EC_KEY *)key);
}
int ECParameters_print_c(uint64_t key) {
    return ECParameters_print_fp(stdout, (EC_KEY *)key);
}
int EC_KEY_print_c(uint64_t key) {
    return EC_KEY_print_fp(stdout, (EC_KEY *)key, 0);
}
int EC_KEY_set_private_key_c(uint64_t key, BIGNUM *prv) {
    return EC_KEY_set_private_key((EC_KEY *)key, prv);
}
int EC_KEY_set_public_key_c(uint64_t key, uint64_t pub) {
    return EC_KEY_set_public_key((EC_KEY *)key, (EC_POINT *)pub);
} 
int PEM_write_bio_EC_PUBKEY_c(const char *pub_key_fn, uint64_t ecKey) {
    BIO *out = NULL;   
    out = BIO_new_file(pub_key_fn, "wb+");
    int ret = PEM_write_bio_EC_PUBKEY(out, (EC_KEY *)ecKey);
    BIO_flush(out);
    BIO_free(out);
    return ret;
}

int PEM_write_bio_ECPrivateKey_c(const char *pri_key_fn, uint64_t ecKey) {
    BIO *out = NULL;
    out = BIO_new_file(pri_key_fn, "wb+");
    int ret = PEM_write_bio_ECPrivateKey(out, (EC_KEY *)ecKey, NULL, NULL, 0, NULL, NULL);
    BIO_flush(out);
    BIO_free(out);
    return ret;
}

int PEM_write_bio_ECParams_c(const char *para_key_fn, uint64_t ecGroup) {
    BIO *out = NULL;
    out = BIO_new_file(para_key_fn, "wb+");
    int ret = PEM_write_bio_ECPKParameters(out, (EC_GROUP *)ecGroup);
    BIO_flush(out);
    BIO_free(out);
    return ret;
}

uint64_t PEM_read_bio_ECPrivateKey_c(const char *pri_key_fn)
{   
    EC_KEY *prikey = EC_KEY_new();
    BIO *priio = NULL;
    priio = BIO_new_file(pri_key_fn, "rb");
    prikey = PEM_read_bio_ECPrivateKey(priio, &prikey, NULL, NULL);
    BIO_free(priio);
    return (uint64_t)prikey;
}

uint64_t PEM_read_bio_EC_PUBKEY_c(const char *pub_key_fn)
{   
    EC_KEY *pubkey = EC_KEY_new();
    BIO *priio = NULL;
    priio = BIO_new_file(pub_key_fn, "rb");
    pubkey = PEM_read_bio_EC_PUBKEY(priio, &pubkey, NULL, NULL);
    BIO_free(priio);
    return (uint64_t)pubkey;
}

uint64_t PEM_read_bio_ECPKParameters_c(const char *para_key_fn)
{   
    EC_KEY *parakey = EC_KEY_new();
    BIO *priio = NULL;
    priio = BIO_new_file(para_key_fn, "rb");
    parakey = PEM_read_bio_ECPKParameters(priio, &parakey, NULL, NULL);
    BIO_free(priio);
    return (uint64_t)parakey;
}

uint64_t EC_KEY_new_by_curve_name_c(int nid) {
    EC_KEY *key = EC_KEY_new();
    key = EC_KEY_new_by_curve_name(nid);
    return (uint64_t)key;
}

uint64_t EC_KEY_get0_group_c(uint64_t key) {
    EC_GROUP *group;
    group = EC_KEY_get0_group((EC_KEY *)key);
    return (uint64_t)group;
}