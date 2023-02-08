/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 * Description: openssl rsa.h for Cangjie API
 * Author:
 * Create: 2023-02-02
 * Notes: 
 */
#ifndef CRYPTOCJ_RSA_H
#define CRYPTOCJ_RSA_H

#include <stdint.h>
#include <stdlib.h>
#include <stdbool.h>

RSA *RSA_new_c(void);
void RSA_free_c(RSA *r);
int RSA_size_c(const RSA *r);
int RSA_generate_key_ex_c(RSA *rsa, int bits);
int RSA_check_key_c(const RSA *key);
int RSA_public_encrypt_c(int flen, const unsigned char *from,
                         unsigned char *to, RSA *rsa, int padding);
int RSA_private_encrypt_c(int flen, const unsigned char *from,
                          unsigned char *to, RSA *rsa, int padding);
int RSA_public_decrypt_c(int flen, const unsigned char *from,
                         unsigned char *to, RSA *rsa, int padding);
int RSA_private_decrypt_c(int flen, const unsigned char *from,
                          unsigned char *to, RSA *rsa, int padding);
int RSA_sign_c(int type, const unsigned char *m,
               unsigned int m_length, unsigned char *sigret,
               unsigned int *siglen, RSA *rsa);
int RSA_verify_c(int type, const unsigned char *m,
                 unsigned int m_length, const unsigned char *sigbuf,
                 unsigned int siglen, RSA *rsa);
int PEM_write_bio_RSA_PUBKEY_c(const char *pub_key_fn, RSA *p_rsa,
                               _Bool print, int format);
int PEM_write_bio_RSAPrivateKey_c(const char *pub_key_fn,
                                  RSA *p_rsa, _Bool print);
RSA *PEM_read_bio_RSA_PUBKEY_c(const char *pub_key_fn,
                               _Bool print, int format);
RSA *PEM_read_bio_RSAPrivateKey_c(const char *pub_key_fn,
                                  _Bool print);

#endif