<div align="center">
<h1>cryptocj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.6-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.39.4-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-91.1%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 介绍

cryptocj 是一个安全的密码库，包括密码算法、密钥生成和签名验证。 
该库是对 openSSL 封装的仓颉加密算法 
地址：https://github.com/openssl/openssl  

**特性**：

- 🚀 MD5、RC2、RC4、SHA(SHA1、SHA224、SHA256、SHA384、SHA512)、AES 算法

- 🚀 BIGNUM 计算类、随机数类、位运算、上下文函数

- 🚀 HMAC 摘要算法

- 🚀 DSA 签名验证

- 🚀 DH 通信双方进行密钥协商算法

- 🚀 RSA 加解密和签名验证

- 🚀 ECDSA 签名验证

- 🚀 DES、SM4 对称加密算法

## <img alt="" src="./doc/assets/readme-icon-framework.png" style="display: inline-block;" width=3%/> 架构

### 源码目录

```shell
.
├── doc
├── include
├── lib
├── openssl_c
├── src
│   ├── aescj
│   ├── bignumcj
│   ├── descj
│   ├── dhcj
│   ├── dsacj
│   ├── eccj
│   ├── evpcj
│   ├── hmaccj
│   ├── md5cj
│   ├── rc2cj
│   ├── rc4cj
│   ├── rsacj
│   ├── sha1cj
│   ├── sha224cj
│   ├── sha256cj
│   ├── sha384cj
│   ├── sha512cj
│   ├── sm4cj
│   └── utils
└── test
│   ├── HLT
│   ├── LLT
│   └── UT
├── CHANGELOG.md
├── gitee_gate.cfg
├── LICENSE.txt
├── module.json
├── README.md
├── README.OpenSource
```

- `doc` 存放库的设计文档、使用文档、LLT 用例覆盖报告
- `include` 是编译 C 的时候需要头文件依赖
- `lib` 存放 `copenssl` 的 `crypto` 源码动态库，和 `openssl_c` 编译出来的动态库(编译方式见 [编译](#编译))
- `openssl_c` 是存放封装 `openssl` 部分算法的 `c` 代码
- `src` 是库源码目录
- `test` 存放 HLT 测试用例、LLT 自测用例和 UT 单元测试用例

### 接口说明

主要核心类和全局函数说明,详情见 [API](./doc/feature_api.md)

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/> 使用说明

### 编译

前提：参考 https://github.com/openssl/openssl 官网安装 `openssl`,版本为 `OpenSSL 1.1.1n 15 Mar 2022`。

#### **openssl编译**

进入openssl根目录，在Linux或mysys2中执行以下命令

```shell
sed -i 's/SHARED_NAME\[\([a-z].*\)\]=\([a-z].*\).*mingw64.*\}/SHARED_NAME[\1]=\1/g' build.info
var=`awk '/"linux-generic32".*=>/{print NR}' Configurations/10-main.conf` && sed -i ''"$var"',/\.so\./{s/\.so\..*)/\.so/}' Configurations/10-main.conf
```

1. linux x86_64 编译

   进入openssl根目录，执行下面语句

   ```shell
   ./config -no-asm
   make
   ```
   
2. Windows编译

   进入openssl根目录，执行下面语句

   ```
   ./config -no-asm
   make
   ```


3. ohos编译

   进入openssl根目录，执行下面语句（其中`/usr1/ohos/llvm/bin/`是ohos编译器路径，`/usr1/ohos/llvm/include/aarch64-linux-ohos`是ohos的头文件，请自行设置）

   ```shell
   ./Configure -fPIC no-asm shared no-async linux-aarch64 --cross-compile-prefix="/usr1/ohos/llvm/bin/llvm-"
   make CFLAGS="-I/usr1/ohos/llvm/include/aarch64-linux-ohos --target=aarch64-linux-ohos" LDFLAGS="--target=aarch64-linux-ohos" CC="/usr1/ohos/llvm/bin/clang"
   ```
   

#### **cryptocj编译**

1. linux x86_64 编译

   将上面生成文件 `libcrypto.so`，放入根目录的 `lib` 文件夹下，之后执行

   ```
   ./build_linux.sh
   ```

2. windows x64 编译

   将上面生成文件 `libcrypto.dll`，放入根目录的 `lib` 文件夹下，修改`build_windows.bat`中msys2的路径，之后执行

   ```
   build_windows.bat
   ```

3. ohos编译

   将上面生成ohos版本的文件 `libcrypto.so`，放入根目录的 `lib` 文件夹下，之后执行

   ```shell
   ./build_ohos.sh
   ```

### 功能示例

####  MD5使用样例

```
from cryptocj import md5cj.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(16, item: 0)
    var result: String = String(Array<Char>(33, item: '0'))
    var str: String = "helloworld"
    var ret = md5(str.toUtf8Array(), md)
    result = md5HexToString(md)
    if(result != "fc5e038d38a57032085441e7fe7010b0") {
        return -1
    }
    return 0
}

```

执行结果:

```
0
```

####  RC2 使用样例

```
from cryptocj import rc2cj.*
from cryptocj import utils.*
from encoding import hex.*
from std import collection.*

main() {    
    var rc2key = RC2KEY()
    var keys: String = "1234567896465451"
    var datas: String = "helloword"
    var iv: Array<UInt8> = "53456637".toUtf8Array()
    var res: Array<UInt8> = Array<UInt8>(8, item: 0)
    rc2SetKey(rc2key, keys.toUtf8Array(), 0)
    // 编码
    var inside: Array<UInt8> = datas.toUtf8Array()
    var insides2: ArrayList<Array<UInt8>> = arrayTo2Array(inside, 8)
    var a: ArrayList<UInt8> = ArrayList<UInt8>()
    for(i in 0..insides2.size) { 
        rc2CbcEncrypt(insides2[i], res, rc2key, iv, RC2_ENCRYPT)
        var b = res
        a.appendAll(b)
    }
    var resultE = toHexString(a.toArray())
    if(resultE != "173e2d3a6ede8c18262920ec196a6cbd") {
        return -1
    }
    // 解码
    var deRes: Array<UInt8> = Array<UInt8>(8, item: 0)
    var deData = fromHexString(resultE).getOrThrow()
    var insides3: ArrayList<Array<UInt8>> = arrayTo2Array(deData, 8)
    var c: ArrayList<UInt8> = ArrayList<UInt8>() 
    iv = "53456637".toUtf8Array()
    for(i in 0..insides3.size) { 
        rc2CbcEncrypt(insides3[i], deRes, rc2key, iv, RC2_DECRYPT)
        var b = deRes
        c.appendAll(b)
    }
    var decryptRes = String.fromUtf8(c.toArray())
    if(!decryptRes.contains(datas)) {
        return -1
    }
    return 0
}

```
执行结果:

```
0
```
####  RC4 使用样例

```
from cryptocj import rc4cj.*
from encoding import base64.*
from std import collection.*

main() {    
    var keys: Array<UInt8> = "1234567891111111".toUtf8Array()
    var indata: Array<UInt8> = "helloword".toUtf8Array()
    var encodeRes = rc4Encode(indata, keys)
    var decodeRes = rc4Decode(encodeRes, keys)
    if(toBase64String(encodeRes) != "Dqd7cGrLT0a7" || String.fromUtf8(decodeRes) != "helloword") {
        return -1
    }
    return 0
}

func rc4Encode(indata: Array<UInt8>, keys: Array<UInt8>): Array<UInt8> {
    var indataLen: Int32 = Int32(indata.size)
    var keysLen: Int32 = Int32(keys.size)
    var outdata: Array<UInt8> = Array<UInt8>(Int64(indataLen) , item: 0)
    if(indataLen == 0 || keysLen == 0) {
        return outdata
    }
    var key = RC4KEY()
    rc4SetKey(key, keys)
    rc4(key, indata, outdata)
    return outdata
}

func rc4Decode(indata: Array<UInt8>, keys: Array<UInt8>): Array<UInt8> {
    var indataLen: Int32 = Int32(indata.size)
    var keysLen: Int32 = Int32(keys.size)
    var outdata: Array<UInt8> = Array<UInt8>(Int64(indataLen) , item: 0)
    if(indataLen == 0 || keysLen == 0) {
        return outdata
    }
    var key = RC4KEY()
    rc4SetKey(key, keys)
    rc4(key, indata, outdata)
    return outdata
}
```
执行结果:

```
0
```
####  SHA(SHA1、SHA224、SHA256、SHA384、SHA512) 使用样例

```
from cryptocj import sha1cj.*
from encoding import hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0)
    var result: String = String(Array<Char>(SHA_DIGEST_LENGTH * 2 + 1, item: '0'))
    var str: String = "helloworld"
    sha1(str.toUtf8Array(), md)
    result = toHexString(md)
    if(result != "6adfb183a4a2c94a2f92dab5ade762a47889a5a1") {
        return -1
    }
    return 0
}

```

执行结果:

```
0
```

####  AES 使用样例

```
from cryptocj import aescj.*
from cryptocj import utils.*
from encoding import hex.*
from std import collection.*
from std import unicode.*

main() {    
    var keys: Array<UInt8> = "1234567812345678".toUtf8Array()
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalg".toUtf8Array()
    var encodeRes = aesEncode(inside, keys)
    if(toHexString(encodeRes) != "7da4e06948c190ecf633625517c1e7cbd40afb1fbe2dd55438c8f806c1c549d5") {
        return -1
    }
    var decodeRes = aesDecode(encodeRes, keys)
    if(!String.fromUtf8(decodeRes).contains("skfhafahglkahglahglkahgalg")) {
        return -1
    }
    return 0
}

func aesEncode(inside: Array<UInt8>, keys: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    var keyRet = aesSetEncryptKey(keys, 128, key)
    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesEncrypt(data[i], outside, key)
        res.appendAll(outside)
    }   
    return res.toArray()
}

func aesDecode(inside: Array<UInt8>, keys: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    var keyRet = aesSetDecryptKey(keys, 128, key)
    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesDecrypt(data[i], outside, key)
        res.appendAll(outside)
    }   
    return res.toArray()
}


```
执行结果:

```
0
```
####  HMAC 使用样例

```
from cryptocj import hmaccj.*
from encoding import hex.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.Md5
    var key: Array<UInt8> = "test1280".toUtf8Array()
    var data: Array<UInt8> = "0123456789ABCDEF".toUtf8Array()
    var md: Array<UInt8> = Array<UInt8>(16, item: 0)
    hmac(algorithm, key, data, md)

    if(toHexString(md) != "5539dccd74dffdb0c671cc88c930bc25") {
        return -1
    }
    return 0
}
```
执行结果:

```
0
```
#### DSA 使用样例

```
from cryptocj import dsacj.*
from std import os.posix.*

main() {  
    var path: String = getcwd()
    var ret: Int32 = 0
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,53,54,55,56,57,48,78,89,90]
    let dsa = dsaNew()
    dsaGenerateParameters(dsa, 1024)
    dsaGenerateKey(dsa)
    pemWriteDsaPara("${path}/dsaParams.pem", dsa, false)
    pemWriteDsaPri("${path}/dsaPri.pem", dsa, true)
    pemWriteDsaPub("${path}/dsaPub.pem", dsa, false)
    var sign_string: SINCALLOC = SINCALLOC(dsa)
    var res: SINSTR = dsaSign(DsaTypeId.NID_sha1, input_string, sign_string, dsa)
    var sinArray: Array<UInt8> = res.getArrayUtf8()
    ret = dsaVerify(DsaTypeId.NID_sha1, input_string, res, dsa)
    if(ret != 1) {
        return -1
    }
    return 0 
}

```
执行结果:

```
0
```
#### DH 使用样例

```
from cryptocj import dhcj.*
from cryptocj import bignumcj.*
from encoding import base64.*
main() {  
    let d1: DH = dhNew()
    let d2: DH = dhNew()
    var ret: Int32 = 0
    var size1: Int32 = 0
    var size2: Int32 = 0
    var p: CPointer<BIGNUM> = CPointer<BIGNUM>()
    var g: CPointer<BIGNUM> = CPointer<BIGNUM>()
    var q: CPointer<BIGNUM> = CPointer<BIGNUM>()
    var d1Pub: CPointer<BIGNUM> = CPointer<BIGNUM>()
    var d2Pub: CPointer<BIGNUM> = CPointer<BIGNUM>()
    /* 生成d1 的密钥参数*/
    dhGenerateParameters(d1, 512, DHGENERATOR.DH_GENERATOR_2)
    /* 检查密钥参数 */
    dhCheck(d1)
    /* d1 生成公私钥 */
    dhGenerateKey(d1)
    /* p和g为公开的密钥参数,因此可以拷贝 */
    p = dhGetP(d1)
    g = dhGetG(d1)
    d1Pub = dhGetPubKey(d1)
    /* d1 检查公钥 */
    dhCheckPubKey(d1, d1Pub)
    dnSetPQG(d2, p, q, g)
    /* d2 生成公私钥,用于测试生成共享密钥 */
    dhGenerateKey(d2)
    d2Pub = dhGetPubKey(d2)
    /* 密钥大小 */
    size1 = dhSize(d1)
    size2 = dhSize(d2)
    /* 计算共享密钥 */
    var sharekey1: SHAREMALLOC = SHAREMALLOC(d1)
    var sharekey2: SHAREMALLOC = SHAREMALLOC(d2)
    var (len1, sharekey11) = dhComputeKey(sharekey1, d2Pub, d1)
    var (len2, sharekey22) = dhComputeKey(sharekey2, d1Pub, d2)
    var (len3, sharekey33) = dhComputePaddeKey(sharekey1, d2Pub, d1)
    var (len4, sharekey44) = dhComputePaddeKey(sharekey2, d1Pub, d2)

    if(len1 != len2 || sharekey11 != sharekey22) {
       return -1
    }
    return 0 
}
```
执行结果:

```
0
```
#### RSA 使用样例

```
from cryptocj import rsacj.*
from cryptocj import bignumcj.*
from cryptocj import utils.*
from encoding import hex.*
from std import collection.*
from std import unicode.*

main() {
    var r: RSA = rsaNew()
    var bit: Int32 = 1024
    let ret = rsaGenerateKey(r, bit) 
    var len: Int32
    var flen: Int32 
    var padding: Int32
    flen = rsaSize(r)
    let inside: Array<UInt8> = Array<UInt8>(Int64(flen) , item: 0)
    var out: Array<UInt8> = Array<UInt8>(Int64(flen * 2), item: 0)
    var outside: Array<UInt8> = Array<UInt8>(inside.size , item: 0)
    let c = RSA_NO_PADDING
    flen = c.getFlen(flen)
    for (i in 0..Int64(flen)) {
        inside[i] = UInt8(i)
    }
    len = rsaPrivateEncrypt(flen, inside, out, r, c)
    len = rsaPublicDecrypt(len, out, outside, r, c)
    if (outside[0..Int64(flen)].toString() != inside[0..Int64(flen)].toString()) {
        rsaFree(r)
        return -1
    }
    len = rsaPublicEncrypt(flen, inside, out, r, c)
    len = rsaPrivateDecrypt(len, out, outside, r, c)
    if (outside[0..Int64(flen)].toString() != inside[0..Int64(flen)].toString()) {
        rsaFree(r)
        return -1
    }
    rsaFree(r)
    return 0
}
```
执行结果:

```
0
```
#### ECC 使用样例

ec_pri.pem 私钥内容

```
-----BEGIN EC PRIVATE KEY-----
MHcCAQEEIABuIWCDVlRlwTMWil2jjxAOgr3n0f7trsUQ5GDQ1EtwoAoGCCqBHM9V
AYItoUQDQgAEjQY/9Vs0KoRoRWzFELo+W4ovlSh9xNGDkgM+5FvKmSGg5EsW/DxK
KnkHGORtg3uQzAAjDkRt2/sxLsLy7YrUhQ==
-----END EC PRIVATE KEY-----
```
ec_pub.pem 公钥内容

```
-----BEGIN PUBLIC KEY-----
MFkwEwYHKoZIzj0CAQYIKoEcz1UBgi0DQgAEjQY/9Vs0KoRoRWzFELo+W4ovlSh9
xNGDkgM+5FvKmSGg5EsW/DxKKnkHGORtg3uQzAAjDkRt2/sxLsLy7YrUhQ==
-----END PUBLIC KEY-----
```

```
from cryptocj import eccj.*
from encoding import hex.*
from std import os.posix.*

main() {  
    var path: String = getcwd() 
    var s: String = "e665c280cf27dacd1f1b6b053cb307f32ee32fd0"
    var dgst: Array<UInt8> = fromHexString(s).getOrThrow()
    var keyPri: EC_KEY = ecKeyNew()
    var ret: Int32 = 0
    // 从文件读取私钥
    keyPri = pemReadEcPri("${path}/ec_pri.pem")
    // 获取ECC 密钥大小字节数
    let buf_len = ecdsaSize(keyPri)
    //分配内存，buffer用来保存签名后的数据
    let sigbuf: SIN_MALLOC = SIN_MALLOC(buf_len)
    //签名
    let sin: SINSTR = ecdsaSign(dgst, sigbuf, keyPri)
    // 从文件读取公钥
    var keyPub: EC_KEY = ecKeyNew()
    keyPub = pemReadEcPub("${path}/ec_pub.pem")
    // 验签
    ret = ecdsaVerify(dgst, sin, keyPub)
    ecKeyFree(keyPri)
    ecKeyFree(keyPub)
    if(ret != 1) {
       return -1
    }
    return 0 
}
```
执行结果:

```
0
```

#### 3DES 使用样例

```
from cryptocj import descj.*
from cryptocj import evpcj.*
from encoding import hex.*

main() {   
    let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
    let encryptData: Array<UInt8> = encrypt(DES.desEde3Cbc, input)
    let decryptData: Array<UInt8> = decrypt(DES.desEde3Cbc,encryptData) 
    println("---DES.desEde3Cbc---")
    println("原数据: ${input.toString()}") 
    println("加密后数据: ${encryptData.toString()}") 
    println("解密后数据: ${decryptData.toString()}") 
    println("加密后数据 hex:${toHexString(encryptData)}")
    return 0
}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "012345670123456701234567".toUtf8Array()
    let iv: Array<UInt8> = "12345678".toUtf8Array()
    return  DES.encrypt(c, input, key, iv)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "012345670123456701234567".toUtf8Array()
    let iv: Array<UInt8> = "12345678".toUtf8Array()
    return  DES.decrypt(c, input, key, iv)   
}
```

执行结果:

```
---DES.desEde3Cbc---
原数据: [104, 101, 108, 108, 111, 119, 111, 108, 114, 116, 121, 104, 106, 104, 121, 117]
加密后数据: [91, 68, 112, 118, 226, 212, 143, 240, 80, 163, 215, 34, 229, 128, 106, 181, 103, 96, 135, 83, 53, 247, 89, 68]
解密后数据: [104, 101, 108, 108, 111, 119, 111, 108, 114, 116, 121, 104, 106, 104, 121, 117]
加密后数据 hex:5b447076e2d48ff050a3d722e5806ab56760875335f75944
```

#### SM4 使用样例

```
from cryptocj import sm4cj.*
from cryptocj import evpcj.*
from encoding import hex.*

main() {   
    let input: Array<UInt8> = "hellowolrtyhjhyu".toUtf8Array()    
    let encryptData: Array<UInt8> = encrypt(SM4.sm4Cbc, input)
    let decryptData: Array<UInt8> = decrypt(SM4.sm4Cbc,encryptData) 
    println("---SM4.sm4Cbc---")
    println("原数据: ${input.toString()}") 
    println("加密后数据: ${encryptData.toString()}") 
    println("解密后数据: ${decryptData.toString()}") 
    println("加密后数据 hex:${toHexString(encryptData)}")
    return 0
}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "0123456701234567".toUtf8Array()
    let iv: Array<UInt8> = "1234567812345678".toUtf8Array()
    return  SM4.encrypt(c, input, key, iv)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "0123456701234567".toUtf8Array()
    let iv: Array<UInt8> = "1234567812345678".toUtf8Array()
    return  SM4.decrypt(c, input, key, iv)   
}
```

执行结果:

```
---SM4.sm4Cbc---
原数据: [104, 101, 108, 108, 111, 119, 111, 108, 114, 116, 121, 104, 106, 104, 121, 117]
加密后数据: [168, 44, 163, 211, 249, 104, 5, 67, 99, 179, 252, 68, 168, 233, 45, 247, 215, 54, 83, 245, 236, 12, 94, 12, 218, 66, 162, 29, 128, 102, 51, 234]
解密后数据: [104, 101, 108, 108, 111, 119, 111, 108, 114, 116, 121, 104, 106, 104, 121, 117]
加密后数据 hex:a82ca3d3f968054363b3fc44a8e92df7d73653f5ec0c5e0cda42a21d806633ea
```

## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/>参与贡献

欢迎给我们提交 PR，欢迎给我们提交 issue，欢迎参与任何形式的贡献。