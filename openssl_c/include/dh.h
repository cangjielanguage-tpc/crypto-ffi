/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 * Description: openssl dh.h for Cangjie API
 * Author:
 * Create: 2023-02-02
 * Notes: 
 */
#ifndef CRYPTOCJ_DH_H
#define CRYPTOCJ_DH_H

#include <stdint.h>
#include <stdlib.h>
#include <stdbool.h>
#include <openssl/bn.h>

DH *DH_new_c(void);
void DH_free_c(DH *r);
int DH_size_c(const DH *dh);
int DH_generate_parameters_ex_c(DH *ret, int prime_len, int generator);
int DH_check_c(const DH *dh, int ret);
int DH_generate_key_c(DH *dh);
int DH_check_pub_key_c(const DH *dh, const BIGNUM *pub_key, int ret);
int DH_compute_key_c(unsigned char *key, const BIGNUM *pub_key, DH *dh);
int DH_compute_key_padded_c(unsigned char *key, const BIGNUM *pub_key, DH *dh);
int DHparams_print_c(const DH *x);

const BIGNUM *DH_get0_p_c(const DH *dh);
const BIGNUM *DH_get0_q_c(const DH *dh);
const BIGNUM *DH_get0_g_c(const DH *dh);
const BIGNUM *DH_get0_priv_key_c(const DH *dh);
const BIGNUM *DH_get0_pub_key_c(const DH *dh);
int DH_set0_pqg_c(DH *dh, BIGNUM *p, BIGNUM *q, BIGNUM *g);
int DH_set0_key_c(DH *dh, BIGNUM *pub_key, BIGNUM *priv_key);
int PEM_write_bio_DHparams_c(const char *params_fn, char *fn_type, DH *x);
DH *PEM_read_bio_DHparams_c(const char *params_fn, char *fn_type);

#endif