#include <stdio.h>
#include <openssl/hmac.h>
#include <openssl/objects.h>
#include "hmac.h"

unsigned long HMAC_CTX_new_c()
{
    HMAC_CTX *c = HMAC_CTX_new();
    return (unsigned long)c;
}
int HMAC_Init_c(unsigned long ctx, const void *key, int len, const char *algorithm)
{   
    const EVP_MD *md = EVP_get_digestbyname(algorithm);
    return HMAC_Init(ctx, key, len, md);
}
int HMAC_Update_c(unsigned long ctx, const unsigned char *data, size_t len) {
    return HMAC_Update((HMAC_CTX *)ctx, data, len);
}
int HMAC_Final_c(unsigned long ctx, unsigned char *md, unsigned int len) {
    return HMAC_Final((HMAC_CTX *)ctx, md, &len);
}
unsigned char *HMAC_c(const char *algorithm, const void *key, int key_len,
                    const unsigned char *data, size_t data_len,
                    unsigned char *md, unsigned int md_len) {
    const EVP_MD *evp_md = EVP_get_digestbyname(algorithm);
    return HMAC(evp_md, key, key_len, data, data_len, md, &md_len);                   
}