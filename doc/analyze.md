# crypto 三方库开发分析

## 已实现的功能

- RC4算法
- Base64 编解码
- blowfish 算法
- des 算法
- hmac 算法
- md2 散列算法
- md4 散列算法
- md5 散列算法
- sha1 散列算法
- sha256 散列算法
- SM3 国密算法
- SM4 国密算法

## 未实现功能

- math 基础类，已实现的有bigint、模幂和模逆，未实现的有有限域、椭圆曲线计算（用于SM2）（目前算法实现还没用到）。

- BlockCipher 功能是后面对所有的算法进行抽象（目前算法实现还没用到）

- Bcypt 算法（文件加密工具），一种 hash 算法（应该好实现）<br>
查阅资料只有js 和 node js 开发的 https://github.com/lwlsimm/bcypt

- RSA 基于模幂和模逆 <br>
    有java 可参考，license: Apache License 2.0
    https://github.com/wustrive2008/aes-rsa-java

- SM2、ECC 基于椭圆曲线，比较难实现<br>
    实现方案：<br>

| 实现方案 | 参考地址 | license | 依赖 | 备注 |
| --- | --- |  --- | --- | --- |
| Go  | https://github.com/tjfoc/gmsm |Apache License 2.0 | ASN.1 <br>math/bigInt | 可能有法律风险 |
|java |参考JCE  JCA |  |  | 需自己设计实现 |
|  c  | https://github.com/guanzhi/GmSSL | Apache License 2.0 |  |宏比较多，直接翻译比较困难<br>封装c(感觉库owner 更愿意自己设计自己实现) |
|  c  | owner专有代码（不对外开放），需要时间翻译为仓颉 | |  | |




    