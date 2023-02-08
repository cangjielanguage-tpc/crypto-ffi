/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 * Description: openssl hmac.h for Cangjie API
 * Author:
 * Create: 2023-02-02
 * Notes: 
 */
#ifndef CRYPTOCJ_HMAC_H
#define CRYPTOCJ_HMAC_H

#include <stdint.h>
#include <stdlib.h>
#include <stdbool.h>

HMAC_CTX *HMAC_CTX_new_c();
int HMAC_Init_c(HMAC_CTX *ctx, const void *key, int len, const char *algorithm);
int HMAC_Update_c(HMAC_CTX *ctx, const unsigned char *data, size_t len);
int HMAC_Final_c(HMAC_CTX *ctx, unsigned char *md, unsigned int len);
unsigned char *HMAC_c(const char *algorithm, const void *key, int key_len,
                      const unsigned char *data, size_t data_len,
                      unsigned char *md, unsigned int md_len);

#endif