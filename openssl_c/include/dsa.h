# include <openssl/types.h>
# include <stdlib.h>
# include <stdbool.h>

uint64_t DSA_new_c(void); 
void DSA_free_c(uint64_t r);
int DSA_size_c(uint64_t dsa);

int DSA_sign_c(int type, const unsigned char *dgst, unsigned char *sig,
                                   unsigned int *siglen, uint64_t dsa);

int DSA_verify_c(int type, const unsigned char *dgst, int dgst_len,
                                      const unsigned char *sigbuf, int siglen, uint64_t dsa);
int DSA_print_fp_c(uint64_t dsa);
int DSA_generate_key_c(uint64_t dsa);
int DSA_generate_parameters_ex_c(uint64_t dsa, int bits);
uint64_t DSA_do_sign_c(const unsigned char *dgst, int dlen, const char *pri_key_fn, _Bool print);
int DSA_do_verify_c(const unsigned char *dgst, int dgst_len, uint64_t sig, const char *pub_key_fn, _Bool print);
int PEM_write_bio_DSAPublicKey_c(const char *pub_key_fn, uint64_t p_dsa, _Bool print);
int PEM_write_bio_DSAPrivateKey_c(const char *pub_key_fn, uint64_t p_dsa, _Bool print);
int PEM_write_bio_DSAparams_c(const char *pub_key_fn, size_t p_dsa, _Bool print);
uint64_t PEM_read_bio_DSAPrivateKey_c(const char *pri_key_fn, _Bool print);
uint64_t PEM_read_bio_DSA_PUBKEY_c( const char *pub_key_fn, _Bool print);
unsigned char *sign_string_calloc_c(uint64_t dsa);