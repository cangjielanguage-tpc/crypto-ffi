<div align="center">
<h1>cryptocj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.5-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.35.6-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-94.9%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 介绍
cryptocj 是对 C 语言的 openSSL 封装的仓颉加密算法 
地址：https://www.openssl.org/

**特性**：

- 🚀 MD5、RC2、RC4、SHA(SHA1、SHA224、SHA256、SHA384、SHA512)、AES 算法

- 🚀 BIGNUM 计算类、随机数类、位运算、上下文函数

- 🚀 HMAC 摘要算法

- 🚀 DSA 签名验证

- 🚀 DH 通信双方进行密钥协商算法

- 🚀 RSA 加解密和签名验证

- 🚀 ECC 算法

##    <img alt="" src="./doc/assets/readme-icon-framework.png" style="display: inline-block;" width=3%/> 架构

### 源码目录

```shell
.
├── doc
├── gitee_gate.cfg
├── lib
│   └── libcrypto.so
├── module.json
├── README.md
├── CHANGELOG.md
├── LICENSE
├── LICENSE.txt
├── src
│   └── aescj
│   └── bignumcj
│   └── dhcj
│   └── dsacj
│   └── eccj
│   └── hmaccj
│   └── md5cj
│   └── rc2cj
│   └── rc4cj
│   └── rsacj
│   └── sha1cj
│   └── sha224
│   └── sha256
│   └── sha384
│   └── sha512
│   └── utils
└── test
    ├── HLT
    ├── LLT
    └── UT
```

- `doc`是库的设计文档、提案、库的使用文档、LLT 用例覆盖报告
- `src`是库源码目录
- `test`是存放测试用例，包括 HLT 用例、LLT 用例和 UT 用例
- `lib`是存放 `copenssl` 的 `crypto`源码动态库

### 接口说明

主要是核心类和成员函数说明,详情见 [API](./doc/api.md)

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/>使用说明

### 编译

1. 进入 openssl_c/src 目录下

```
make clean
make
```
2. 引入 testJekins 包,保持原目录结构

地址：https://gitee.com/HW-PLLab/testJekins 将 src 下 ci_test 放入 cryptocj 根目录下

```
cpm clean
cpm update
git clone https://gitee.com/HW-PLLab/testJekins
apt-get install python3
python3 ci_test/main.py build
python3 ci_test/main.py test
```

### 示例
各种算法示例见 test/LLT

####  MD5加密样例

```
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import md5cj.*
from encoding import hex.*

main() {    
    //存储md5的hex结果
    var md: Array<UInt8> = Array<UInt8>(16, item: 0)
    //存储hex对应的字符串结果
    var result: String = String(Array<Char>(33, item: '0'))
    
    var str: String = "helloworld"
    var ret = md5(str, md)
    result = md5HexToString(md)
    println(result)
    if(result != "fc5e038d38a57032085441e7fe7010b0") {
        return -1
    }
    return 0
}

```

## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/>参与贡献

欢迎给我们提交 PR，欢迎给我们提交 issue，欢迎参与任何形式的贡献。