### cryptocj 三方库设计说明

#### 1 需求场景分析

实现基于全强度通用密码库，具体算法有 MD5、RC2、RC4、SHA(SHA1、SHA224、SHA256、SHA384、SHA512)、SM2、AES、EC、DES、ENCODE、DECODE、RSA等。

#### 2 三方库对外提供的特性

- 实现基于全强度通用密码库

#### 3 License分析

Apache License 2.0

#### 4 依赖分析 

from std import ffi.c.*

#### 5 算法设计文档

##### 5.1 MD5

###### 5.1.1 介绍

MD5 算法，是一种被广泛使用的哈希算法，它可以产生出一个 128 位（16 字节）的散列值，用于确保信息传输完整一致性。MD5 代替了 MD2、MD4 算法。MD5 算法的应用领域非常广泛，包括数据加密、数据校验、数字签名等。在 Linux 系统中，主要应用 MD5 对明文进行加密，在文件的上传和下载中为了校验文件是否被改动过，需要提供文件的 MD5 散列值，而在数字签名中先要利用 MD5 计算报文。1996年后该算法被证实存在弱点，可以被加以破解，对于需要高度安全性的数据，专家一般建议改用其他算法，如 SHA-2。2004年，证实 MD5 算法无法防止碰撞，因此不适用于安全性认证，如 SSL 公开密钥认证或是数字签名等用途。

###### 5.1.2 实现方案

	对 openSSL C库的封装实现
	
###### 5.1.3 接口设计

💡 MD5CTX

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  init  | / | 初始化构造 |

💡 MD5 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| md5Update  | c: MD5CTX<br> data: String <br> len: Int32| Int32 | 循环调用此函数,可以将不同的数据加在一起计算MD5,成功返回1,失败返回0 |
| md5Final  | md: Array<UInt8><br> c: MD5CTX| Int32 | 输出MD5结果数据,成功返回1,失败返回0 |
| md5  | d: String<br> n: Int32 <br> md: Array<UInt8> | String |直接计算出MD5的值 |

##### 5.2 RC2 

###### 5.2.1 介绍

RC2 是一种对称加密算法，所见到的安全解决方案中，使用 RC2 的算法不多，从资料上看，RC2 算法可以替代 DES 算法，而且计算速度快，能在 16 位计算机上实现，密钥长度从 1 到 128 字节都可以。一般采用 16 字节，计算的数据块为 8 字节。

###### 5.2.2 实现方案

对 openSSL C库的封装实现

###### 5.2.3 接口设计

💡 RC2KEY 结构体

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  ini  | / | 初始化 |

💡 RC2 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| rc2SetKey  | KEY: RC2KEY <br> len: Int32 <br> data: String <br> bits: Int32| Unit  | 设置密钥 |
| rc2EcbEncrypt  | in: String <br> out: String <br> key: RC2KEY <br> enc: Int32| Unit  | RC2 ecb计算 |
| rc2Encrypt  | data: UInt64 <br> key: RC2KEY | Unit  | RC2加密计算，此函数是被其他库函数调用的底层函数； |
| rc2Decrypt  | data: UInt64 <br> key: RC2KEY | Unit  | RC2解密计算，此函数被其他函数调用的底层函数 |
| rc2CbcEncrypt  | in: String <br> out: String <br>length: Int64<br> ks: RC2KEY <br> iv: String<br> enc: Int32| Unit  | RC2 cbc加密/解密计算； |
| rc2Cfb64Encrypt  | in: String <br> out: String <br>length: Int64<br> schedule: RC2KEY <br> ivec: String<br> num: Int32<br> enc: Int32| Unit  | RC2的cfb64 加密/解密计算； |
| rc2Ofb64Encrypt  | in: String <br> out: String <br>length: Int64<br> schedule: RC2KEY <br> ivec: String<br> num: Int32| Unit  | RC2 的 ofb64 加密； |


##### 5.3 RC4 

###### 5.3.1 介绍

RC4（Ron Rivest Cipher 4）是一种流加密算法，密钥长度可变。它加解密使用相同的密钥，属于对称加密算法，是使用最广泛的序列密码。RC4 是一种基于非线性数据表变换的序列密码。它以一个足够大的数据表（S盒）为基础，对表进行非线性变换，产生非线性的密钥流序列。它是一个可变密钥长度、面向字节操作的序列密码，该算法以随机置换作为基础。

###### 5.3.2 实现方案

对 openSSL C 库的封装实现

###### 5.3.3 接口设计

💡 RC4KEY 结构体

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  init | / | 初始化|

💡 RC4 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| rc4SetKey  | key: RC4KEY <br>  len: Int32 <br> data: String | String | 生成key |
| rc4  | key: RC4KEY <br>  len: Int32 <br> indata: String <br> outdata: String | String | 加解密 |

##### 5.4 SHA

###### 5.4.1 介绍

SHA-1（英语：Secure Hash Algorithm 1，中文名：安全散列算法）是一种密码散列函数，美国国家安全局设计，并由美国国家标准技术研究所（NIST）发布为联邦数据处理标准（FIPS）。SHA-1可以生成一个被称为消息摘要的160位（20字节）散列值，散列值通常的呈现形式为40个十六进制数。SHA1算法，是对MD5的升级，计算结果长度20个字节；推荐用户使用此算法，SHA384，SHA512是对SHA1的升级。

###### 5.4.2 实现方案

对 openSSL C库的封装实现

###### 5.4.3 接口设计

💡 SHACTX 结构体

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  ini  | / | 初始化 |


💡 SHA1 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| sha1Update  | c: SHACTX <br> data: String <br> len: Int32| Int32 | 用户调用此函数，计算SHA1的值,返回值： 1 成功，0失败 |
| sha1Final  | md: String <br> c: SHACTX | Int32 | 输出SHA1的数据, 返回值： 1 成功，0失败|
| sha1  | d: String <br> n: Int32 <br> md: String | String | sha1Init,sha1Update,sha1Final 三个函数的组合；直接计算出sha1数值 |

💡 SHA224CTX 结构体

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  ini  | / | 初始化 |

💡 SHA224 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| sha224Update  | c: SHA224CTX <br> data: String <br> len: Int32| Int32 | 用户循环调用此函数，可以将不同数据加在一起计算SHA1的值,返回值： 1 成功，0失败 |
| sha224Final  | md: String <br> c: SHA224CTX | Int32 | 输出SHA224的数据, 返回值： 1 成功，0失败|
| sha224  | d: String <br> n: Int32 <br> md: String | String | sha224Init,sha224Update,sha224Final 三个函数的组合；直接计算出sha224数值 |

💡 SHA256CTX 结构体

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  ini  | / | 初始化 |

💡 SHA256 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| sha256Update  | c: SHA256CTX <br> data: String <br> len: Int32| Int32 | 用户循环调用此函数，可以将不同数据加在一起计算SHA1的值,返回值： 1 成功，0失败 |
| sha256Final  | md: String <br> c: SHA256CTX | Int32 | 输出SHA256的数据, 返回值： 1 成功，0失败 |
| sha256  | d: String <br> n: Int32 <br> md: String | String | sha256Init,sha256Update,sha256Final 三个函数的组合；直接计算出sha256数值 |

💡 SHA384CTX 结构体

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  ini  | / | 初始化 |

💡 SHA384 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| sha384Update  | c: SHA384CTX <br> data: String <br> len: Int32| Int32 | 用户循环调用此函数，可以将不同数据加在一起计算SHA1的值,返回值： 1 成功，0失败 |
| sha384Final  | md: String <br> c: SHA384CTX | Int32 | 输出SHA384的数据, 返回值： 1 成功，0失败|
| sha384  | d: String <br> n: Int32 <br> md: String | String | sha384Init,sha384Update,sha384Final 三个函数的组合；直接计算出sha384数值 |

💡 SHA512CTX 结构体

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  ini  | / | 初始化 |

💡 SHA512 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| sha512Update  | c: SHA512CTX <br> data: String <br> len: Int32| Int32 | 用户循环调用此函数，可以将不同数据加在一起计算SHA1的值,返回值： 1 成功，0失败 |
| sha512Final  | md: String <br> c: SHA512CTX | Int32 | 输出SHA512的数据, 返回值： 1 成功，0失败 |
| sha512  | d: String <br> n: Int32 <br> md: String | String | sha512Init,sha512Update,sha512Final 三个函数的组合；直接计算出sha512数值 |

##### 5.5 AES 

###### 5.5.1 介绍

密码学中的高级加密标准（Advanced Encryption Standard，AES），又称 Rijndael加密法，是美国联邦政府采用的一种区块加密标准。这个标准用来替代原先的DES，已经被多方分析且广为全世界所使用。经过五年的甄选流程，高级加密标准由美国国家标准与技术研究院（NIST）于2001年11月26日发布于FIPS PUB 197，并在2002年5月26日成为有效的标准。2006年，高级加密标准已然成为对称密钥加密中最流行的算法之一。

###### 5.5.2 实现方案

对 openSSL C库的封装实现

###### 5.5.3 接口设计

💡 AESKEY 结构体

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  ini  | 初始化 |  |

💡 AES 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| aesSetEncryptKey  |userKey: String <br> bits: Int32 <br> key: AESKEY   | Int32 | 生成加密的key |
| aesSetDecryptKey  |userKey: String <br> bits: Int32 <br> key: AESKEY   | Int32 | 生成解密的key |
| aesEncrypt  |in: String <br> out: String <br> key: AESKEY   | / |使用AES加密key |
| aesDecrypt  |in: String <br> out: String <br> key: AESKEY |   /    | 使用AES解密key   |
| aesEcbEncrypt  | in: String <br> out: String <br> key: AESKEY <br> enc: Int32 |/| AES算法ECB模式  |
| aesCbcEncrypt|in: String <br> out: String <br>length: Int32 <br> key: AESKEY <br>ivec: String<br> enc: Int32|/|AES算法CBC模式|
| aesCfb128Encrypt|in: String <br> out: String <br>length: Int32 <br> key: AESKEY <br>ivec: String<br>num: Int32<br> enc: Int32|/|AES算法CFB128模式|
| aesCfb1Encrypt|in: String <br> out: String <br>length: Int32 <br> key: AESKEY <br>ivec: String<br>num: Int32<br> enc: Int32|/|AES算法CFB1模式|
| aesCfb8Encrypt|in: String <br> out: String <br>length: Int32 <br> key: AESKEY <br>ivec: String<br>num: Int32<br> enc: Int32|/|AES算法CFB8模式|
| aesOfb128Encrypt|in: String <br> out: String <br>length: Int32 <br> key: AESKEY <br>ivec: String<br>num: Int32|/|AES算法OFB128模式|
| aesIgeEncrypt|in: String <br> out: String <br>length: Int32 <br> key: AESKEY <br>ivec: String<br>enc: Int32|/|AES算法IGE模式|
| aesBiIgeEncrypt|in: String <br> out: String <br>length: Int32 <br> key: AESKEY <br> key2: AESKEY<br>ivec: String<br>enc: Int32 |/|AES算法BI_IGE模式|
| aesWrapKey|key:AESKEY<br> iv: String<br>out: String<br>in: String<br>inlen: UInt32   |Int32||
| aesUnWrapKey|key:AESKEY<br> iv: String<br>out: String<br>in: String<br>inlen: UInt32 |Int32||

