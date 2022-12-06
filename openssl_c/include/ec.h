#include <stdint.h>
# include <stdlib.h>
# include <stdbool.h>

uint64_t EC_KEY_new_c(void);
uint64_t EC_POINT_c();
uint64_t EC_GROUP_c();
uint64_t EC_builtin_curve_c();
uint64_t curves_malloc(size_t crv_len);
size_t EC_get_builtin_curves_c(uint64_t r, size_t nitems);
uint64_t EC_GROUP_new_by_curve_name_c(int nid);
int EC_KEY_set_group_c(uint64_t key, uint64_t group);
int EC_KEY_generate_key_c(uint64_t key);
int EC_KEY_check_key_c(uint64_t key);
int ECDSA_size_c(uint64_t eckey);
unsigned char *sign_malloc_c(int size);
int ECDSA_sign_c(int type, const unsigned char *dgst, unsigned char *sig,
                unsigned int *siglen, uint64_t eckey);
int ECDSA_verify_c(int type, const unsigned char *dgst,
                const unsigned char *sig,
                int siglen, uint64_t eckey);
uint64_t EC_KEY_get0_public_key_c(uint64_t key);
int ECDH_compute_key_c(char *out, size_t outlen,
                        uint64_t pub_key,
                        uint64_t ecdh);

void EC_KEY_free_c(uint64_t key);
BIGNUM *EC_KEY_get0_private_key_c(uint64_t key);
int ECParameters_print_c(uint64_t key);
int EC_KEY_print_c(uint64_t key);
int EC_KEY_set_private_key_c(uint64_t key, BIGNUM *prv);
int EC_KEY_set_public_key_c(uint64_t key, uint64_t pub);
int PEM_write_bio_EC_PUBKEY_c(const char *pub_key_fn, uint64_t ecKey);
int PEM_write_bio_ECPrivateKey_c(const char *pri_key_fn, uint64_t ecKey);
int PEM_write_bio_ECParams_c(const char *para_key_fn, uint64_t ecGroup);
uint64_t PEM_read_bio_ECPrivateKey_c(const char *pri_key_fn);
uint64_t PEM_read_bio_EC_PUBKEY_c(const char *pub_key_fn);
uint64_t PEM_read_bio_ECPKParameters_c(const char *para_key_fn);
uint64_t EC_KEY_new_by_curve_name_c(int nid);
uint64_t EC_KEY_get0_group_c(uint64_t key);