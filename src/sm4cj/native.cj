package sm4cj

foreign func malloc(size: UIntNative): CPointer<Unit>
foreign func free(p: CPointer<Int32>): Unit

foreign func EVP_sm4_ecb(): UInt64
foreign func EVP_sm4_cbc(): UInt64
foreign func EVP_sm4_cfb128(): UInt64
foreign func EVP_sm4_ofb(): UInt64
foreign func EVP_sm4_ctr(): UInt64
