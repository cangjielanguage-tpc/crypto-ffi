package evpcj

foreign func malloc(size: UIntNative): CPointer<Unit>
foreign func free(p: CPointer<Int32>): Unit

foreign func EVP_enc_null(): UInt64 // cipher
foreign func EVP_CIPHER_CTX_new(): UInt64
foreign func EVP_CIPHER_CTX_free(c: UInt64): Unit
foreign func EVP_CIPHER_CTX_set_padding(c: UInt64, pad: Int32): Int32
foreign func EVP_EncryptInit(ctx: UInt64, 
                            cipher: UInt64,
                            key: CPointer<UInt8>, 
                            iv: CPointer<UInt8>): Int32

foreign func EVP_EncryptUpdate(ctx: UInt64,  
                              out: CPointer<UInt8>,
                              outl: CPointer<Int32>, 
                              `in`: CPointer<UInt8>, 
                              inl:Int32): Int32

foreign func EVP_EncryptFinal(ctx: UInt64,
                              out: CPointer<UInt8>,
                              outl: CPointer<Int32>): Int32

foreign func EVP_DecryptInit(ctx: UInt64, 
                            cipher: UInt64,
                            key: CPointer<UInt8>, 
                            iv: CPointer<UInt8>): Int32

foreign func EVP_DecryptUpdate(ctx: UInt64, 
                               out: CPointer<UInt8>,
                               outl: CPointer<Int32>, 
                               `in`: CPointer<UInt8>, 
                               inl: Int32): Int32

foreign func EVP_DecryptFinal(ctx: UInt64, 
                              outm: CPointer<UInt8>,
                              outl: CPointer<Int32>): Int32