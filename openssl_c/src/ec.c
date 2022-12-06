#include <stdio.h>
#include <openssl/ec.h>
#include <openssl/objects.h>
#include "ec.h"
#include <openssl/pem.h>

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
uint64_t EC_KEY_get0_public_key_c(uint64_t key)
{
    return (EC_POINT *)EC_KEY_get0_public_key((EC_KEY *)key);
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

const char *EC_curve_nid2nist_c(int nid) {
    return EC_curve_nid2nist_c(nid);
}
int EC_curve_nist2nid_c(const char *name) {
    return EC_curve_nist2nid_c(name);
}