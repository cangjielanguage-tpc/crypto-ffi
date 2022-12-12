### cryptocj 三方库设计说明

#### 1 需求场景分析

实现基于全强度通用密码库，具体算法有 MD5、RC2、RC4、SHA(SHA1、SHA224、SHA256、SHA384、SHA512)、SM2、AES、EC、DES、ENCODE、DECODE、RSA等。

#### 2 三方库对外提供的特性

- 实现基于全强度通用密码库

#### 3 License分析

Apache-2.0 license

|  Permissions   | Limitations  |
|  ----  | ----  |
| Commercial use | Trademark use |
| Modification | Liability |
| Distribution | Warranty |
| Patent use |  |
| Private use |  |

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
| md5Update  | c: MD5CTX<br> data: String | / | 循环调用此函数,可以将不同的数据加在一起计算MD5 |
| md5Final  | md: Array<UInt8><br> c: MD5CTX| / | 输出MD5结果数据|
| md5  | d: String <br> md: Array<UInt8> | / |直接计算出MD5的值 |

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
| rc2SetKey  | KEY: RC2KEY  <br> data: String <br> bits: Int32| Unit  | 设置密钥 |
| rc2EcbEncrypt  | in: String <br> out: String <br> key: RC2KEY <br> enc: Int32| Unit  | RC2 ecb计算 |
| rc2Encrypt  | data: UInt64 <br> key: RC2KEY | Unit  | RC2加密计算，此函数是被其他库函数调用的底层函数； |
| rc2Decrypt  | data: UInt64 <br> key: RC2KEY | Unit  | RC2解密计算，此函数被其他函数调用的底层函数 |
| rc2CbcEncrypt  | in: String <br> out: String <br> ks: RC2KEY <br> iv: String<br> enc: Int32| Unit  | RC2 cbc加密/解密计算； |
| rc2Cfb64Encrypt  | in: String <br> out: String <br> schedule: RC2KEY <br> ivec: String<br> enc: Int32| Unit  | RC2的cfb64 加密/解密计算； |
| rc2Ofb64Encrypt  | in: String <br> out: String <br> schedule: RC2KEY <br> ivec: String| Unit  | RC2 的 ofb64 加密； |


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
| rc4SetKey  | key: RC4KEY <br> data: String | / | 生成key |
| rc4  | key: RC4KEY  <br> indata: String <br> outdata: String | / | 加解密 |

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
| sha1Update  | c: SHACTX <br> data: String | / | 用户调用此函数，计算SHA1的值 |
| sha1Final  | md: String <br> c: SHACTX | / | 输出SHA1的数据|
| sha1  | d: String  <br> md: String | / | sha1Init,sha1Update,sha1Final 三个函数的组合；直接计算出sha1数值 |

💡 SHA224CTX 结构体

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  ini  | / | 初始化 |

💡 SHA224 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| sha224Update  | c: SHA224CTX <br> data: String | / | 用户循环调用此函数，可以将不同数据加在一起计算SHA1的值|
| sha224Final  | md: String <br> c: SHA224CTX | / | 输出SHA224的数据|
| sha224  | d: String <br> md: String | / | sha224Init,sha224Update,sha224Final 三个函数的组合；直接计算出sha224数值 |

💡 SHA256CTX 结构体

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  ini  | / | 初始化 |

💡 SHA256 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| sha256Update  | c: SHA256CTX <br> data: String | / | 用户循环调用此函数，可以将不同数据加在一起计算SHA1的值 |
| sha256Final  | md: String <br> c: SHA256CTX | / | 输出SHA256的数据|
| sha256  | d: String <br> md: String | / | sha256Init,sha256Update,sha256Final 三个函数的组合；直接计算出sha256数值 |

💡 SHA384CTX 结构体

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  ini  | / | 初始化 |

💡 SHA384 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| sha384Update  | c: SHA384CTX <br> data: String| / | 用户循环调用此函数，可以将不同数据加在一起计算SHA1的值|
| sha384Final  | md: String <br> c: SHA384CTX | / | 输出SHA384的数据|
| sha384  | d: String <br> md: String | / | sha384Init,sha384Update,sha384Final 三个函数的组合；直接计算出sha384数值 |

💡 SHA512CTX 结构体

| 成员变量 | 类型 | 作用描述 |
| --- | --- | --- |
|  ini  | / | 初始化 |

💡 SHA512 函数分析

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- | --- | ---  |
| sha512Update  | c: SHA512CTX <br> data: String | / | 用户循环调用此函数，可以将不同数据加在一起计算SHA1的值 |
| sha512Final  | md: String <br> c: SHA512CTX | / | 输出SHA512的数据|
| sha512  | d: String <br> md: String | / | sha512Init,sha512Update,sha512Final 三个函数的组合；直接计算出sha512数值 |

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
| aesSetEncryptKey  |userKey: String <br> bits: Int32 <br> key: AESKEY   | / | 生成加密的key |
| aesSetDecryptKey  |userKey: String <br> bits: Int32 <br> key: AESKEY   | / | 生成解密的key |
| aesEncrypt  |in: String <br> out: String <br> key: AESKEY   | / |使用AES加密key |
| aesDecrypt  |in: String <br> out: String <br> key: AESKEY |   /    | 使用AES解密key   |
| aesEcbEncrypt  | in: String <br> out: String <br> key: AESKEY <br> enc: Int32 |/| AES算法ECB模式  |
| aesCbcEncrypt|in: String <br> out: String <br> key: AESKEY <br>ivec: String<br> enc: Int32|/|AES算法CBC模式|
| aesCfb128Encrypt|in: String <br> out: String <br> key: AESKEY <br>ivec: String<br> enc: Int32|/|AES算法CFB128模式|
| aesCfb1Encrypt|in: String <br> out: String  <br> key: AESKEY <br>ivec: String<br> enc: Int32|/|AES算法CFB1模式|
| aesCfb8Encrypt|in: String <br> out: String  <br> key: AESKEY <br>ivec: String<br> enc: Int32|/|AES算法CFB8模式|
| aesOfb128Encrypt|in: String <br> out: String  <br> key: AESKEY <br>ivec: String|/|AES算法OFB128模式|
| aesIgeEncrypt|in: String <br> out: String <br> key: AESKEY <br>ivec: String<br>enc: Int32|/|AES算法IGE模式|
| aesBiIgeEncrypt|in: String <br> out: String <br> key: AESKEY <br> key2: AESKEY<br>ivec: String<br>enc: Int32 |/|AES算法BI_IGE模式|
| aesWrapKey|key:AESKEY<br> iv: String<br>out: String<br>in: String  |/||
| aesUnWrapKey|key:AESKEY<br> iv: String<br>out: String<br>in: String |/||

##### 5.6 BIGNUM 

###### 5.6.1 介绍

大数一般指的是位数很多的数。计算机表示的数的大小是有限的，精度也是有限的，它不能支持大数运算。密码学中采用了很多大数计算，为了让计算机实现大数运算，用户需要定义自己的大数表示方式并及实现各种大数运算。Openssl为我们提供了这些功能，主要用于非对称算法。

###### 5.6.2 特性

- 生成随机的大数。

###### 5.6.3 接口设计

💡 初始化函数

| 成员函数    | 参数 | 返回值 | 备注  |
| ----------- | --- | ------ | ----- |
| bnNew  | / | CPointer&lt; BIGNUM&gt;| 创建一个空的大数对象。|
| bnClear  | a: CPointer&lt;BIGNUM&gt; |/| 将 a 中所有项均赋值为 0，但是内存并没有释放。|
| bnFree  | a: CPointer&lt;BIGNUM&gt; | /| 释放大数对象，每个创建的大数对象都需要释放。|
| bnClearFree  | a: CPointer&lt;BIGNUM&gt; | /| 相当与将 bnFree 和 bnClear 综合，要不就赋值 0，要不就释放空间。|

💡 计算类函数

| 成员函数    | 参数 | 返回值 | 备注  |
| ----------- | --- | ------ | ----- |
| bnSetWord  | a: CPointer&lt;BIGNUM&gt;<br> w: UInt64 | /| 将整数设置给大数对象。|
| bnGetWord  | a: CPointer&lt;BIGNUM&gt; | UInt64| 从大数中提取整数。|
| bnCmp  |a: CPointer&lt;BIGNUM&gt;<br> b: CPointer&lt;BIGNUM&gt;  |Int32 |比较两个大数 |
| bnBn2dec  | a: CPointer&lt;BIGNUM&gt; |String |从大数提取 10 进制字符串。 |
| bnCopy  | a: CPointer&lt;BIGNUM&gt;<br> b: CPointer&lt;BIGNUM&gt; | CPointer&lt;BIGNUM&gt;| 将 b 复制给 a ，正确返回 a。 |
| bnDup  | a: CPointer&lt;BIGNUM&gt; | CPointer&lt;BIGNUM&gt;|新建一个 BIGNUM 结构，将 a 复制给新建结构返回。 |
| bnSwap  |a: CPointer&lt;BIGNUM&gt;<br> b: CPointer&lt;BIGNUM&gt;  | /|交换 a，b。 |
| bnNumBits  | a: CPointer&lt;BIGNUM&gt; | Int32| 返回 a 占用的比特数。|
| bnNumBitsWord  | a: UInt64 |Int32 |他返回有意义比特的位数，例如 0x00000111 为 9。 |
| bnValueOne  | / | CPointer&lt;BIGNUM&gt;|返回一个为 1 的大数。 |
| bnUcmp  | a: CPointer&lt;BIGNUM&gt;<br> b: CPointer&lt;BIGNUM&gt; |Int32 |判断 a 与 b 的绝对值是否相等。 |
| bnIsZero  |a: CPointer&lt;BIGNUM&gt;  | Bool|判断 a 是不是为 0。 |
|bnIsOne   |a: CPointer&lt;BIGNUM&gt;  |Bool | 判断 a 是不是 1。|
|bnIsWord   | a: CPointer&lt;BIGNUM&gt;<br> w: UInt64 |Bool |判断 a 是不是值 w。 |
| bnAdd  |r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> b: CPointer&lt;BIGNUM&gt;  |/ |对大数执行整数加法操作。 |
| bnIsOdd  |a: CPointer&lt;BIGNUM&gt;  |Bool |判断a是不是一个奇数 |
| bnSub  | r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> b: CPointer&lt;BIGNUM&gt; | /| 计算a与b的差，值储存在r中<br> r = a - b|
|bnAddWord   |a: CPointer&lt;BIGNUM&gt;<br> w: UInt64  | /|大数 a 加上 w，值储存在 a 中，a = a + w |
| bnSubWord  |a: CPointer&lt;BIGNUM&gt;<br> w: UInt64  |/ | 大数 a 减去 w，值储存在 a 中，a = a - w|
| bnMulWord  | a: CPointer&lt;BIGNUM&gt;<br> w: UInt64 | /| 大数 a 乘以 w，值储存在 a 中，a = a * w |
| bnDivWord  | a: CPointer&lt;BIGNUM&gt;<br> w: UInt64 |/ |大数 a 除以 w，值储存在 a 中，返回余数 a = a / w |
| bnModWord  | a: CPointer&lt;BIGNUM&gt;<br> w: UInt64 | /|大数 a 模 w，返回余数 |
|bnMul   |r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> b: CPointer&lt;BIGNUM&gt;<br> ctx: CPointer&lt;BN_CTX&gt; |/ |计算a与b的积，值储存在r中 r = a * b |
|bnSqr  |r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> ctx: CPointer&lt;BN_CTX&gt;| /| 计算a的平方，值储存在r中，r = a * a|
|bnDiv   |dv: CPointer&lt;BIGNUM&gt;<br> rem: CPointer&lt;BIGNUM&gt;<br> m: CPointer&lt;BIGNUM&gt;<br> d: CPointer&lt;BIGNUM&gt;<br> ctx: CPointer&lt;BN_CTX&gt; |/ |计算a与d的商，值储存在dv中， rem = a % d |
|bnNnmod   |r: CPointer&lt;BIGNUM&gt;<br> m: CPointer&lt;BIGNUM&gt;<br> d: CPointer&lt;BIGNUM&gt;<br> ctx: CPointer&lt;BN_CTX&gt; |/ | 计算a与m的模，并且结果如果小于0，就加上m，值储存在r中， r = ( (a % m) + m) % m|
|bnModAdd   |r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> b: CPointer&lt;BIGNUM&gt;<br> m: CPointer&lt;BIGNUM&gt;<br> ctx: CPointer&lt;BN_CTX&gt; | /|计算a与b的和，再模m，值储存在r中， r = (a + b) % m |
| bnModSub  |r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> b: CPointer&lt;BIGNUM&gt;<br> m: CPointer&lt;BIGNUM&gt;<br> ctx: CPointer&lt;BN_CTX&gt; |/ |计算a与b的差，再模m，值储存在r中， r = (a - b) % m |
|bnModMul   |r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> b: CPointer&lt;BIGNUM&gt;<br> m: CPointer&lt;BIGNUM&gt;<br> ctx: CPointer&lt;BN_CTX&gt; |/ |计算a与b的积，再模m，值储存在r中，  r =(a * b) % m|
|bnModSqr   |r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> m: CPointer&lt;BIGNUM&gt;<br> ctx: CPointer&lt;BN_CTX&gt; | /|计算a的平方，再模m，值储存在r中， r = (a * a) % m |
|bnExp   |r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> p: CPointer&lt;BIGNUM&gt;<br> ctx: CPointer&lt;BN_CTX&gt; |/ |计算a的p次方，值储存在r中， r = a^p |
| bnModExp  |r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> p: CPointer&lt;BIGNUM&gt;<br> m: CPointer&lt;BIGNUM&gt;<br> ctx: CPointer&lt;BN_CTX&gt; |/|计算a的p次方，再模m，值储存在r中， r = (a ^ p) % m |
|bnGcd   | r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> b: CPointer&lt;BIGNUM&gt;<br> ctx: CPointer&lt;BN_CTX&gt;|/ | 计算a与b的最大公约数，值储存在r中， r = gcd(a，b)|

💡 随机函数

| 成员函数    | 参数 | 返回值 | 备注  |
| ----------- | --- | ------ | ----- |
|bnRand |rnd: CPointer&lt;BIGNUM&gt;&lt;br&gt; bits: Int32&lt;br&gt; top: Int32&lt;br&gt; bottom: Int32  | / |生成指定位的强随机大数。  |
|bnRandRange  |rnd: CPointer&lt;BIGNUM&gt;&lt;br&gt; range: CPointer&lt;BIGNUM&gt;  | / |生成0 ~ range范围的大数  |
|bnPseudoRand | rnd: CPointer&lt;BIGNUM&gt;&lt;br&gt; bits: Int32&lt;br&gt; top: Int32&lt;br&gt; bottom: Int32 | / | 产生一个伪随机数。 |
|bnPseudoRandRange  |rnd: CPointer&lt;BIGNUM&gt;&lt;br&gt; range: CPointer&lt;BIGNUM&gt; | / | 生成0 ~ range范围的大数 |

💡 与 字符/位 相关的函数

| 成员函数    | 参数 | 返回值 | 备注  |
| ----------- | --- | ------ | ----- |
| bnBn2bin  | a: CPointer&lt;BIGNUM&gt;  | (String，Int32)  | 将 |a| 转化为二进制返回，并返回它的长度  |
| bnBin2bin  |s: String<br> len: Int32<br> ret: CPointer&lt;BIGNUM&gt;   | /  |  将 s 中前 len 位的正整数转化为大数存在 ret |   
|bnBn2hex   | a: CPointer&lt;BIGNUM&gt;  | String  |  将大数转化为十六进制的字符串返回 |
| bnHex2bn  | a: CPointer&lt;BIGNUM&gt;<br> str: String  | /  |  将十六进制字符串转换为大数 |
|bnDec2bn   | a: CPointer&lt;BIGNUM&gt;<br> str: String  | /  | 将十进制字符串转换为大数  |
| bnSetBit  |a: CPointer&lt;BIGNUM&gt;<br> n: Int32   | /  |  将a中的第n位设置为1，假如a小于n位将扩展 |
| bnClearBit  | a: CPointer&lt;BIGNUM&gt;<br> n: Int32  | /  | 将 a 中的第 n 为设置为 0，假如 a 小于 n 位，a 保持不变 |
| bnIsBit  | a: CPointer&lt;BIGNUM&gt;<br> n: Int32  | Bool  |测试a中的第n位是否已经设置   |
|bnMaskBit   |a: CPointer&lt;BIGNUM&gt;<br> n: Int32   |/   |  将a截断至n位，假如a小于n位将出错 |
|  bnLshift1 | r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;  | /  | a左移1位，结果存于r  |
|bnRshift1  |r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;   | /  | a右移1位，结果存于r  |
|bnLshift   |r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> n: Int32  |  / | a左移n位，结果存于r  |
| bnRshift  | r: CPointer&lt;BIGNUM&gt;<br> a: CPointer&lt;BIGNUM&gt;<br> n: Int32  | /  |  a右移n位，结果存于r |

💡 上下文结构

| 成员函数    | 参数 | 返回值 | 备注  |
| ----------- | --- | ------ | ----- |
| bnCtxNew  | /  |  CPointer&lt;BN_CTX&gt;  | 申请一个新的上下文结构   |
| bnCtxFree  | c: CPointer&lt;BN_CTX&gt;  |  /  |  释放上下文结构  |


##### 5.7 DSA 

###### 5.7.1 介绍

DSA 算法是一种公钥算法。 DES算法为密码体制中的对称密码体制，又被称为美国数据加密标准，是1972年美国IBM公司研制的对称密码体制加密算法。 明文按64位进行分组，密钥长64位，密钥事实上是56位参与DES运算（第8、16、24、32、40、48、56、64位是校验位， 使得每个密钥都有奇数个1）分组后的明文组和56位的密钥按位替代或交换的方法形成密文组的加密方法。

###### 5.7.2 特性

实现签名验证功能

###### 5.7.3 接口设计

💡 AlgorithmType

```
public enum AlgorithmType <: ToString{
    | NID_md5
    | NID_sha1
    | NID_sha256
    | NID_sha384
    | NID_sha512
    | NID_md5_sha1
    | NULL

    /*
     * 获取各类型值
     *
     * 返回值 Int32 - 返回各个类型的值
     */
    public func getNum(): Int32
}
```
💡 DSASIG

| 成员函数 | 参数|返回值   | 备注               |
| -------- | ------|--- | ------------------ |
| init  |  | |初始化 DSASIG |
| init  | r: UInt64 | |初始化 DSASIG |
| getDsaSign  |  | UInt64|获取 DSASIG 值 |

💡 DSA

| 成员函数 | 参数|返回值   | 备注               |
| -------- | ------|--- | ------------------ |
| init  |  | |初始化 DSA |
| init  | d: UInt64 | |初始化 DSA |
| getDsa  |  | UInt64|获取 DSA 值 |

💡 SINCALLOC

| 成员函数 | 参数|返回值   | 备注               |
| -------- | ------|--- | ------------------ |
| init  |  |dsa: DSA |初始化 SINCALLOC |
| getSinCalloc  |  |CString |获取签名值地址 |

💡 SINSTR

| 成员函数 | 参数|返回值   | 备注               |
| -------- | ------|--- | ------------------ |
| init  |  |s: CString<br> l: Int32 |初始化 SINSTR |
| getSinStr  |  |CString |获取签名值地址 |
| getSinLen  |  |Int32 |获取签名值长度 |
| getArrayUtf8  |  |Array&lt;UInt8&gt; |获取签名值 |

💡 DSA 主要函数

| 主要函数  | 参数   | 返回值 | 备注     |
| ---- | ---------- | ------ | -------- |
| dsaNew                  |    |DSA | 生成一个DSA数据结构  |
| dsaFree                 |  dsa: DSA       |      |   释放DSA数据结构。    |
| dsaGenerateParameters | dsa: DSA<br> bits: Int32 |     |    生成密钥参数。        |
| dsaGenerateKey          | dsa: DSA |       | 根据密钥参数生成公私钥。|
| dsaSign                |types: DsaTypeId<br> dgst: Array&lt;UInt8&gt;<br> sig: Array&lt;UInt8&gt;<br> dsa: DSA  |      |     DSA签名         |
| dsaVerify  |types: DsaTypeId<br> dgst: Array&lt;UInt8&gt;<br> sigbuf: Array&lt;UInt8&gt;<br> siglen: Int32<br> dsa: DSA  | Int32     |    DSA 验证          |
| dsaSize  |dsa: DSA  |  Int32    |    获取DSA密钥长度的字节数。          |
| dsaPrint  |dsa: DSA  | Int32     |     将 DSA 密钥及相关参数输出         |
| pemWriteDsaPub |pub_key_fn: String<br> dsa: DSA<br> isPrint: Bool  |      |  生成 DSA 公钥 pem 文件            |
| pemWriteDsaPri |pub_key_fn: String<br> dsa: DSA<br> isPrint: Bool  |      |  生成 DSA 私钥 pem 文件            |
| pemWriteDsaPara |pub_key_fn: String<br> dsa: DSA<br> isPrint: Bool  |      |  生成 DSA 密钥参数 pem 文件            |
| pemReadDsaPri|  pri_key_fn: String<br> isPrint: Bool |DSA |       | 从 私钥文件读取 DSA 私钥|
| pemReadDsaPub  |pub_key_fn: String<br> isPrint: Bool  |DSA      |      从公钥文件读取 DSA 公钥        |
| dsaDoSign  |dgst: Array&lt;UInt8&gt;<br> pri_key_fn: String<br> isPrint: Bool  | DSASIG     |   DSA 数字签名           |
| dsaDoVerify |dgst: Array&lt;UInt8&gt;<br> sig: DSASIG<br> pub_key_fn: String<br> isPrint: Bool  | Int32     |  DSA 数字签名验证            |

##### 5.8 EC 

###### 5.8.1 介绍

椭圆曲线(ECC)算法是一种公钥算法，它比流行的RSA算法有很多优点：

1）安全性能更高 ， 如160位ECC与1024位RSA、DSA有相同的安全强度。

2）计算量小，处理速度快， 在私钥的处理速度上（解密和签名），ECC比RSA、DSA快得多。

3）存储空间占用小 ECC的密钥尺寸和系统参数与RSA、DSA相比要小得多， 所以占用的存储空间小得多。

4）带宽要求低。

###### 5.8.2 特性

- ECC算法(crypto/ec)
- 椭圆曲线数字签名算法ECDSA (crypto/ecdsa)
- 椭圆曲线密钥交换算法ECDH(crypto/dh)

###### 5.8.3 接口设计

💡  CurvesId

椭圆曲线


| 成员函数 | 参数 | 返回值 | 备注         |
| -------- | ---- | ------ | ------------ |
| getNum      | /    | Int32    | 获得椭圆曲线对应 id|

💡  EC_KEY

密钥数据结构

| 成员函数 | 参数 | 返回值 | 备注         |
| -------- | ---- | ------ | ------------ |
| ini      |  key: UInt64   |  /    | 初始化 EC_KEY |
| getEcKey      |  /   |  UInt64    | Get ECC key 值 |
| free      |   /  |  /    | Release ECC key 值 |

💡  EC_POINT

ECC 公钥

| 成员函数 | 参数 | 返回值 | 备注           |
| -------- | ---- | ------ | -------------- |
| ini      | /    | point: UInt64      | 初始化 EC_POINT|
| getEcPoint      | /    | UInt64      | 获取 ECC 公钥值 |

💡  EC_GROUP

ECC 密钥参数

| 成员函数 | 参数 | 返回值 | 备注                  |
| -------- | ---- | ------ | --------------------- |
| ini      | group: UInt64    | /      | 初始化 EC_GROUP |
| getEcGroup  | /    | UInt64     | 获取 ECC 密钥参数值 |

💡  SIN_MALLOC

为签名值分配内存

| 成员函数 | 参数 | 返回值 | 备注           |
| -------- | ---- | ------ | -------------- |
| ini      | size: Int32    | /      | 初始化 SIN_MALLOC |
| ini      |  /   | CString     | 获取签名值内存 |


💡  SINSTR

签名结果

| 成员函数 | 参数 | 返回值 | 备注           |
| -------- | ---- | ------ | -------------- |
| ini      | s: CString<br/> l: Int32    | /      | 初始化 SINSTR |
| getSinStr      | /    | CString     | 获取签名值 |
| getSinLen      |  /   | CString     | 获取签名值长度 |
| getArrayUtf8      |   /  | Array&lt;UInt8&gt;     | 获取签名值 |

💡  ECC

| 主要函数    | 参数   | 返回值  | 备注                               |
| ---- | -------- | ------- | --------------- |
| ecKeyNew  |  /    |  EC_KEY |   创建 ECC 密钥结构     |
| ecPoint  | /     | EC_POINT   |  创建 ECC 公钥结构      |
|ecGroup   |  /    | EC_GROUP   | 创建 ECC 密钥参数结构       |
|  ecGroupNewByCurveName |  nid: CurvesId    | EC_GROUP   | 根据椭圆曲线 id 值创建 EC 密钥参数结构       |
|ecKeySetGroup   |  key: EC_KEY<br/> group: EC_GROUP    |   / |  设置密钥参数。      |
| ecKeyGetGroup  | key: EC_KEY     |  EC_GROUP  |  获取密钥参数。      |
| ecKeyGenerateKey  | key: EC_KEY     |   / |  根据密钥参数生成公私钥。      |
|ecKeyCheckKey   | key: EC_KEY     |  /  | 检查密钥。       |
| ecdsaSize  |  eckey: EC_KEY    | Int32   |  返回签名的最大长度。       |
|ecdsaSign   |dgst: Array&lt;UInt8&gt;<br/> sig: SIN_MALLOC<br/> eckey: EC_KEY      | SINSTR   |  使用提供的私钥进行签名      |
| ecdsaVerify  |  dgst: Array&lt;UInt8&gt;<br/> sig: SINSTR<br/> eckey: EC_KEY    | Int32   |  使用指定的公钥验证签名。      |
|ecKeyGet0PublicKey   | key: EC_KEY     | EC_POINT   |  获取 EC 公钥。      |
|ecKeyGet0PrivateKey   |  key: EC_KEY    | CPointer&lt;BIGNUM&gt;   |获取 EC 私钥。        |
| ecdhComputeKey  | outlen: Int32<br/> pub_key: EC_POINT<br/> ecdh: EC_KEY     | Int32<br/> Array&lt;UInt8&gt;   |  获取共享密钥。      |
|ecKeyFree   | key: EC_KEY     | /   |  释放 EC_KEY 结构。       |
|ecParamstersPrint   |  key: EC_KEY    | /   |打印 EC 密钥参数。        |
|ecKeyPrint   |  key: EC_KEY    | /   |  打印 EC 密钥。      |
|pemWriteEcPub   | pub_key_fn: String<br/> ecKey: EC_KEY     |  /  | 将 EC 公钥写入 pem 文件。       |
|pemWriteEcPri   |  pri_key_fn: String<br/> ecKey: EC_KEY    | /   |  将 EC 私钥写入 pem 文件。      |
| pemWriteEcPara  |  para_key_fn: String<br/> ecGroup: EC_GROUP    | /   | 将 EC 公密钥参数写入 pem 文件。       |
| pemReadEcPri  | pri_key_fn: String     | EC_KEY   |  从文件读取私钥。      |
| pemReadEcPub  | pub_key_fn: String     |EC_KEY    | 从文件读取公钥。       |
| pemReadEcPara  | para_key_fn: String     |EC_GROUP    | 从文件读取密钥参数。       |
| ecKeyNewByCurveName  | nid: CurvesId     | EC_KEY   | 使用椭圆曲线直接创建 EC_KEY       |

##### 5.9 HMAC 

###### 5.9.1 介绍

HMAC 是密钥相关的 哈希运算消息认证码（Hash-based Message Authentication Code），HMAC 运算利用 哈希算法 (MD5、SHA1 等)，以 一个密钥 和 一个消息 为输入，生成一个 消息摘要 作为 输出。

###### 5.9.2 特性

数据加密

###### 5.9.3 接口设计

💡 enum AlgorithmType

```
| SHA1		
| SHA224		
| SHA256		
| SHA384		
| SHA512	
| MD5
```

| 成员函数 | 参数 | 返回值 | 备注         |
| -------- | ---- | ------ | ------------ |
| toString      | /    | String      | 转化为 string |
| getBits      | /    | Int32      | 获取各摘要类型加密后位数 |

💡  主要类 HMACCJ

| 主要函数 | 参数                                                         | 返回值       | 备注 |
| -------- | ------------------------------------------------------------ | ------------ | ---- |
| init     | / |  /|  初始化 HMACCJ    |
| hmacInit   | key: Array&lt;UInt8&gt;<br> algorithm: AlgorithmType|  /|  hmac 摘要计算初始化    |
|hmacUpdate|data: Array&lt;UInt8&gt;|/|进行摘要计算，该函数可运行多次，对多个数据摘要|
|hmacFinal|md: Array&lt;UInt8&gt;|/|进行摘要计算，配合 hmacInit、 hmacUpdate 一起使用|

💡  主要函数 hmac
| 主要函数 | 参数                                                         | 返回值       | 备注 |
| -------- | ------------------------------------------------------------ | ------------ | ---- |
| hmac     | algorithm: AlgorithmType<br> key: Array&lt;UInt8&gt;<br> data: Array&lt;UInt8&gt;<br> md: Array&lt;UInt8&gt; |  /|  总的摘要算法  |

##### 5.9 DH 

###### 5.9.1 介绍

DH算法是W.Diffie和M.Hellman提出的。此算法是最早的公钥算法。它实质是一个通信双方进行密钥协商的协议：两个实体中的任何一个使用自己的私钥和另一实体的公钥，得到一个对称密钥，这一对称密钥其它实体都计算不出来。DH算法的安全性基于有限域上计算离散对数的困难性。离散对数的研究现状表明：所使用的DH密钥至少需要1024位，才能保证有足够的中、长期安全。

###### 5.9.2 特性

通信双方进行密钥协商

###### 5.9.3 接口设计

💡 enum DHGENERATOR

```
| DH_GENERATOR_2		
| DH_GENERATOR_3		
| DH_GENERATOR_5
```

| 成员函数 | 参数 | 返回值 | 备注         |
| -------- | ---- | ------ | ------------ |
| getNum      | /    | Int32    | 获取生成器的值 |

💡  主要类 DH

| 主要函数 | 参数                                                         | 返回值       | 备注 |
| -------- | ------------------------------------------------------------ | ------------ | ---- |
| init     | / |  /|  初始化    |
| init   | d: UInt64|  /|  初始化    |
|getDh|/|UInt64|获取 DH 值|

💡  主要类 SHAREMALLOC

| 主要函数 | 参数                                                         | 返回值       | 备注 |
| -------- | ------------------------------------------------------------ | ------------ | ---- |
| init   | dh: DH|  /|  初始化 SHAREMALLOC    |
|getShareMalloc|/|CString| 获得共享密钥内存|

💡  主要函数
| 主要函数 | 参数                                                         | 返回值       | 备注 |
| -------- | ------------------------------------------------------------ | ------------ | ---- |
| dhNew     |/ | DH |  生成 DH 数据结构 |
| dhSize     |dh: DH |Int32  | 获取 DH 密钥长度的字节数。   |
| dhGenerateParameters     |dh: DH, prime_len: Int32, generator: DHGENERATOR |/  | 生成 DH 密钥参数。   |
| dhCheck     |dh: DH |/  | 检查 DH 密钥。   |
| dhGenerateKey     |dh: DH | / |生成 DH 公私钥。    |
| dhCheckPubKey     |dh: DH, pub_key: CPointer<BIGNUM> |/  | 检查公钥。   |
| dhComputeKey     |key: Array<UInt8>, pub_key: CPointer<BIGNUM>, dh: DH | Int32,Array&lt;UInt8&gt; |计算共享密钥，用于数据交换。    |
| dhParamsPrint     |x: DH |/  | 打印 DH 密钥参数。   |
| dhGetP     | dh: DH| CPointer<BIGNUM> | 获取 DH 密钥参数素数。   |
| dhGetQ     |dh: DH | CPointer<BIGNUM> |获取 DH 密钥参数素数。    |
| dhGetG     |dh: DH |CPointer<BIGNUM>  |获取 DH 密钥参数生成器。    |
| dhGetPrivKey     |dh: DH |CPointer<BIGNUM>  | 获取 DH 私钥。   |
| dhGetPubKey     |dh: DH | CPointer<BIGNUM> | 获取 DH 公钥。   |
| dnSetPQG     |dh: DH, p: CPointer<BIGNUM>, q: CPointer<BIGNUM>, g: CPointer<BIGNUM> | / |  设置 DH 密钥参数。  |
| dhSetKey     |dh: DH, pubKey: CPointer<BIGNUM>, privKey: CPointer<BIGNUM> |/  | 设置 DH 公私钥。   |
| pemWriteDHparams     |params_fn: String, x: DH |/  | 将密钥参数输出到 pem 文件   |
| pemReadDHparams     |params_fn: String, x: UInt64 | DH |  从文件读取密钥参数。  |

##### 5.10 RSA 

###### 5.10.1 介绍

RSA算法是一个广泛使用的公钥算法。其密钥包括公钥和私钥。它能用于数字签名、身份认证以及密钥交换。RSA密钥长度一般使用1024位或者更高。

###### 5.10.2 特性

实现加密解密签名验证功能

###### 5.10.3 接口设计

💡 AlgorithmType

```
public enum AlgorithmType <: ToString{
    | RSA_PKCS1_PADDING 
    | RSA_NO_PADDING 
    | RSA_X931_PADDING

    /*
     * 获取单次加密数据的最大长度
     *
     * 参数 flen - RSA秘钥模长
     *
     * 返回值 Int32 - 返回最大长度
     */
    public func getFlen(flen: Int32): Int32

    /*
     * 获取填充模型对应数值
     *
     * 返回值 Int32 - 返回填充模型对应数值
     */
    public func getPadding(): Int32
}
```

💡 RSA

| 成员函数 | 参数|返回值   | 备注               |
| -------- | ------|--- | ------------------ |
| init  |  | |初始化 RSA |
| init  | d: UInt64 | |初始化 RSA |
| getRsa  |  | UInt64|获取 RSA 值 |

💡 RSA 主要函数

| 主要函数  | 参数   | 返回值 | 备注     |
| --------- | ------ | ------ | -------- |
| rsaNew    |        |RSA | 生成一个RSA数据结构  |
| rsaFree   |  rsa: RSA   |      |   释放RSA数据结构。    |
| rsaSize  |rsa: RSA  |  Int32    |    获取RSA密钥长度的字节数。          |
| rsaGenerateKey          | rsa: RSA bits: Int32 |       | 根据密钥参数生成公私钥。|
| rsaCheckKey  |rsa: RSA  |  Int32    |    验证RSA密钥。          |
| rsaPublicEncrypt  |flen: Int32 inside: Array<UInt8> outside: Array<UInt8> rsa: RSA padding: PADDING  |  Int32  |  RSA公钥加密。 |
| rsaPrivateEncrypt |flen: Int32 inside: Array<UInt8> outside: Array<UInt8> rsa: RSA padding: PADDING  |  Int32  |  RSA私钥加密。 |
| rsaPrivateDecrypt |flen: Int32 inside: Array<UInt8> outside: Array<UInt8> rsa: RSA padding: PADDING  |  Int32  |  RSA私钥解密。 |
| rsaPublicDecrypt  |flen: Int32 inside: Array<UInt8> outside: Array<UInt8> rsa: RSA padding: PADDING  |  Int32  |  RSA公钥解密。 |
| rsaSign    |types: RsaTypeId m: Array<UInt8> m_len: UInt32 sigret: Array<UInt8> rsa: RSA  |  Int32 UInt32    |    RSA签名    |
| rsaVerify  |types: RsaTypeId m: Array<UInt8> m_len: UInt32 sigbuf: Array<UInt8> siglen: UInt32 rsa: RSA  | Int32  |  RSA验证   |
| pemWriteRsaPub |pub_key_fn: String<br> rsa: RSA<br> isPrint: Bool format: Int32 |      |  生成 RSA 公钥 pem 文件            |
| pemWriteRsaPri |pub_key_fn: String<br> rsa: RSA<br> isPrint: Bool  |      |  生成 RSA 私钥 pem 文件            |
| pemReadRsaPri  |pri_key_fn: String<br> isPrint: Bool   |RSA              | 从私钥文件读取 RSA 私钥             |
| pemReadRsaPub  |pub_key_fn: String<br> isPrint: Bool format: Int32  |RSA              | 从公钥文件读取 RSA 公钥             |
