# include <openssl/types.h>
# include <stdlib.h>
# include <stdbool.h>

unsigned long HMAC_CTX_new_c();
int HMAC_Init_c(unsigned long ctx, const void *key, int len, const char *algorithm);
int HMAC_Update_c(unsigned long ctx, const unsigned char *data, size_t len);
int HMAC_Final_c(unsigned long ctx, unsigned char *md, unsigned int len);
unsigned char *HMAC_c(const char *algorithm, const void *key, int key_len,
                    const unsigned char *data, size_t data_len,
                    unsigned char *md, unsigned int md_len);