package descj

foreign func malloc(size: UIntNative): CPointer<Unit>
foreign func free(p: CPointer<Int32>): Unit

foreign func EVP_des_ecb(): UInt64
foreign func EVP_des_ede(): UInt64
foreign func EVP_des_ede3(): UInt64
foreign func EVP_des_ede_ecb(): UInt64
foreign func EVP_des_ede3_ecb(): UInt64
foreign func EVP_des_cfb64(): UInt64
foreign func EVP_des_cfb1(): UInt64
foreign func EVP_des_cfb8(): UInt64
foreign func EVP_des_ede_cfb64(): UInt64
foreign func EVP_des_ede3_cfb64(): UInt64
foreign func EVP_des_ede3_cfb1(): UInt64
foreign func EVP_des_ede3_cfb8(): UInt64
foreign func EVP_des_ofb(): UInt64
foreign func EVP_des_ede_ofb(): UInt64
foreign func EVP_des_ede3_ofb(): UInt64
foreign func EVP_des_cbc(): UInt64
foreign func EVP_des_ede_cbc(): UInt64
foreign func EVP_des_ede3_cbc(): UInt64
foreign func EVP_desx_cbc(): UInt64
foreign func EVP_des_ede3_wrap(): UInt64
