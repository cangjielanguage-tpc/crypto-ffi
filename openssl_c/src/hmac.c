/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 * Description: openssl hmac.c for Cangjie API
 * Author:
 * Create: 2023-02-02
 * Notes: 
 */
#include <stdio.h>
#include <openssl/hmac.h>
#include <openssl/objects.h>
#include "hmac.h"

HMAC_CTX *HMAC_CTX_new_c()
{
    HMAC_CTX *c = HMAC_CTX_new();
    return c;
}

int HMAC_Init_c(HMAC_CTX *ctx, const void *key, int len, const char *algorithm)
{
    const EVP_MD *md = EVP_get_digestbyname(algorithm);
    return HMAC_Init_ex(ctx, key, len, md, NULL);
}

int HMAC_Update_c(HMAC_CTX *ctx, const unsigned char *data, size_t len)
{
    return HMAC_Update(ctx, data, len);
}

int HMAC_Final_c(HMAC_CTX *ctx, unsigned char *md, unsigned int len)
{
    return HMAC_Final(ctx, md, &len);
}

unsigned char *HMAC_c(const char *algorithm, const void *key, int key_len,
                      const unsigned char *data, size_t data_len,
                      unsigned char *md, unsigned int md_len)
{
    const EVP_MD *evp_md = EVP_get_digestbyname(algorithm);
    return HMAC(evp_md, key, key_len, data, data_len, md, &md_len);
}