#include <stdint.h>
#include <stdlib.h>
#include <stdbool.h>
#include <openssl/bn.h>

uint64_t DH_new_c(void);
void DH_free_c(uint64_t r);
int DH_size_c(const uint64_t dh);
int DH_generate_parameters_ex_c(uint64_t ret, int prime_len, int generator);
int DH_check_c(const uint64_t dh, int ret);
int DH_generate_key_c(uint64_t dh);
int DH_check_pub_key_c(const uint64_t dh, const BIGNUM *pub_key, int ret);
int DH_compute_key_c(unsigned char *key, const BIGNUM *pub_key, uint64_t dh);
int DH_compute_key_padded_c(unsigned char *key, const BIGNUM *pub_key, uint64_t dh);
int DHparams_print_c(const uint64_t x);

BIGNUM *DH_get0_p_c(const uint64_t dh);
BIGNUM *DH_get0_q_c(const uint64_t dh);
BIGNUM *DH_get0_g_c(const uint64_t dh);
BIGNUM *DH_get0_priv_key_c(const uint64_t dh);
BIGNUM *DH_get0_pub_key_c(const uint64_t dh);
int DH_set0_pqg_c(uint64_t dh, BIGNUM *p, BIGNUM *q, BIGNUM *g);
int DH_set0_key_c(uint64_t dh, BIGNUM *pub_key, BIGNUM *priv_key);
int PEM_write_bio_DHparams_c(const char *params_fn, char *fn_type, uint64_t x);
uint64_t PEM_read_bio_DHparams_c(const char *params_fn, char *fn_type);
unsigned char *sharekey_calloc_c(uint64_t dh);
