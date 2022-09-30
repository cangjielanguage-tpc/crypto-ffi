V0.0.1
- 提供 MD5、RC2、RC4、SHA（SHA1、SHA224、SHA256、SHA384、SHA512）、AES 加密
- AES 的 cbc 加解密时，若不设置密钥会 coredump; 偏移量、输出数组为空时会 coredump。