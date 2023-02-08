/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 * Description: openssl dsa.h for Cangjie API
 * Author:
 * Create: 2023-02-02
 * Notes: 
 */
#ifndef CRYPTOCJ_DSA_H
#define CRYPTOCJ_DSA_H

#include <stdint.h>
#include <stdlib.h>
#include <stdbool.h>

DSA *DSA_new_c(void);
void DSA_free_c(DSA *r);
int DSA_size_c(const DSA *dsa);

int DSA_sign_c(int type, const unsigned char *dgst, unsigned char *sig,
               unsigned int *siglen, DSA *dsa);

int DSA_verify_c(int type, const unsigned char *dgst, int dgst_len,
                 const unsigned char *sigbuf, int siglen, DSA *dsa);
int DSA_print_fp_c(const DSA *dsa);
int DSA_generate_key_c(DSA *dsa);
int DSA_generate_parameters_ex_c(DSA *dsa, int bits);
DSA_SIG *DSA_do_sign_c(const unsigned char *dgst, int dlen, const char *pri_key_fn, _Bool print);
int DSA_do_verify_c(const unsigned char *dgst, int dgst_len, DSA_SIG *sig, const char *pub_key_fn, _Bool print);
int PEM_write_bio_DSAPublicKey_c(const char *pub_key_fn, DSA *p_dsa, _Bool print);
int PEM_write_bio_DSAPrivateKey_c(const char *pub_key_fn, DSA *p_dsa, _Bool print);
int PEM_write_bio_DSAparams_c(const char *pub_key_fn, DSA *p_dsa, _Bool print);
DSA *PEM_read_bio_DSAPrivateKey_c(const char *pri_key_fn, _Bool print);
DSA *PEM_read_bio_DSA_PUBKEY_c(const char *pub_key_fn, _Bool print);
unsigned char *sign_string_calloc_c(DSA *dsa);

#endif