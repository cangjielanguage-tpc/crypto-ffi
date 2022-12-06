# include <openssl/types.h>
# include <stdlib.h>
# include <stdbool.h>

unsigned long RSA_new_c(void);
void RSA_free_c(uint64_t r);
int RSA_size_c(const uint64_t r);
int RSA_generate_key_ex_c(uint64_t rsa, int bits);
int RSA_check_key_c(const unsigned long );
int RSA_public_encrypt_c(int flen, const unsigned char *from,
                       unsigned char *to, uint64_t rsa, int padding);
int RSA_private_encrypt_c(int flen, const unsigned char *from,
                        unsigned char *to, uint64_t rsa, int padding);
int RSA_public_decrypt_c(int flen, const unsigned char *from,
                       unsigned char *to, uint64_t rsa, int padding);
int RSA_private_decrypt_c(int flen, const unsigned char *from,
                        unsigned char *to, uint64_t rsa, int padding); 
int RSA_sign_c(int type, const unsigned char *m, 
                                     unsigned int m_length, unsigned char *sigret, 
                                     unsigned int *siglen, uint64_t rsa);
int RSA_verify_c(int type, const unsigned char *m, 
                                       unsigned int m_length, const unsigned char *sigbuf, 
                                       unsigned int siglen, uint64_t rsa);
int PEM_write_bio_RSA_PUBKEY_c(const char *pub_key_fn, uint64_t p_rsa, 
                                                    _Bool print, int format);
int PEM_write_bio_RSAPrivateKey_c(const char *pub_key_fn, 
                                                        uint64_t p_rsa, _Bool print);
uint64_t PEM_read_bio_RSA_PUBKEY_c(const char *pub_key_fn, 
                                                        _Bool print, int format);
uint64_t PEM_read_bio_RSAPrivateKey_c(const char *pub_key_fn, 
                                                            _Bool print);    