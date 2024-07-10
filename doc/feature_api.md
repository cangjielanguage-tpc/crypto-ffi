# cryptocj 库

## 介绍

cryptocj 是一个安全的密码库，包括常用的密码算法、常用的密钥生成和签名验证。 该库是对 C 语言的 openSSL 封装的仓颉加密算法 地址：https://www.openssl.org/

## 1 提供SHA、MD5、HMAC摘要算法。

前置条件：NA 

场景：
1. OHOS， Linux， windows平台下可解析和生成 YAML 数据，支持 YAML1.1和1.2中对锚点，标签，地图合并的支持

约束：
1. MD5 摘要长度为 16
2. SHA1 摘要长度为 20
3. SHA224 摘要长度为 28
4. SHA256 摘要长度为 32
5. SHA384 摘要长度为 48
6. SHA512 摘要长度为 64
7. HMAC 提供 MD5 和 SHA 的摘要

性能：支持版本几何性能持平

可靠性：NA

### 1.1 MD5

支持 MD5 多数据和单数据摘要

#### 1.1.1 主要接口

```
// 加密后数据长度
public let MD5_DIGEST_LENGTH: Int64 = 16
```

##### class MD5CTX

MD5 初始化

```cangjie
public class MD5CTX {
    /*
     * 初始化 md5 
     */
    public init()
}
```
#### 1.1.2 全局函数

```cangjie
/*
 * 循环调用此函数,可以将不同的数据加在一起计算 MD5
 * 
 * 参数 c - 初始化 MD5CTX
 * 参数 data - 需要加密的数据
 * 返回值 Unit
 */
public func md5Update(c: MD5CTX, data: Array<UInt8>): Unit 

/*
 * 输出 MD5 加密结果数据
 * 
 * 参数 md - 加密后的数据
 * 参数 c - 初始化 MD5CTX
 * 返回值 Unit
 */
public func md5Final(md: Array<UInt8>, c: MD5CTX): Unit

/*
 * 总的加密算法，可直接使用
 * 
 * 参数 data - 需要加密的数据
 * 参数 md - 加密后的数据
 * 返回值 Unit
 */
public func md5(data: Array<UInt8>, md: Array<UInt8>): Unit

/*
 * 总的加密算法，可直接使用
 * 
 * 参数 md - 需要转换的数组
 * 返回值 String - 转换后的32位字符串
 */
public func md5HexToString(md: Array<UInt8>): String
```

#### 1.1.3 示例

##### md5使用

代码如下：

```cangjie
from crypto4cj import md5cj.*
from encoding import hex.*

main() {    
    //存储md5的hex结果
    var md: Array<UInt8> = Array<UInt8>(16, item: 0)
    //存储hex对应的字符串结果
    var result: String = String(Array<Char>(33, item: '0'))
    var arr: Array<UInt8> = "helloworld".toArray()
    var ret = md5(arr, md)
    result = md5HexToString(md)
    if(result != "fc5e038d38a57032085441e7fe7010b0") {
        return -1
    }
    return 0
}
```

运行结果如下：

```cangjie
0
```
##### MD5CTX、md5Update、md5Final 结合使用

代码如下：

```cangjie
from crypto4cj import md5cj.*
from std import convert.*
from encoding import hex.*

main() {   
    var ret: Int32 = -1
    var md: Array<UInt8> = Array<UInt8>(MD5_DIGEST_LENGTH, item: 0)
    var buf: String = String(Array<Char>((MD5_DIGEST_LENGTH * 2 + 1), item: '0'))
    var data1: Array<UInt8> = "微信运动".toArray()
    var data2: Array<UInt8> = "helloworld2".toArray()
    // 初始化 
    var c = MD5CTX() 
    // 添加数据
    md5Update(c, data1)
    md5Update(c, data2)

    // 计算结果
    md5Final(md, c)
    buf = md5HexToString(md)
    if(buf != "39064f955169198ebe6d1aec5949d45f") {
        return -1
    }
    return 0
}

```

运行结果如下：

```cangjie
0
```

### 1.2 SHA

支持 SHA1、SHA224、SHA256、SHA384、SHA512 多数据和单数据摘要

#### 1.2.1 SHA1

##### 1.2.1.1 主要接口

```
// 加密后数据的长度
public let SHA_DIGEST_LENGTH: Int64 = 20
```

###### class SHACTX

```
/*
 * 初始化 SHACTX 
 */
public init()
```

##### 1.2.1.2 全局函数

```
/*
 * 内部进行加密运算
 * 
 * 参数 c - 初始化 SHACTX
 * 参数 data - 加密的数据
 * 返回值 Unit
 */
public func sha1Update(c: SHACTX, data: Array<UInt8>): Unit

/*
 * 输出加密后的数据
 * 
 * 参数 md - 加密后数据
 * 参数 c - 初始化 SHACTX
 * 返回值 Unit
 */
public func sha1Final(md: Array<UInt8>, c: SHACTX): Unit

/*
 * 加密数据
 * 
 * 参数 data - 加密的数据
 * 参数 md - 加密后的数据
 * 返回值 Unit
 */
public func sha1(data: Array<UInt8>, md: Array<UInt8>): Unit
```
##### 1.2.1.3 示例

```
from crypto4cj import sha1cj.*
from encoding import hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0)
    var result: String = String(Array<Char>(SHA_DIGEST_LENGTH * 2 + 1, item: '0'))
    var arr: Array<UInt8> = "helloworld".toArray()
    sha1(arr, md)
    result = toHexString(md)
    if(result != "6adfb183a4a2c94a2f92dab5ade762a47889a5a1") {
        return -1
    }
    return 0
}


```

运行结果如下：

```cangjie
0
```

#### 1.2.2 SHA224

##### 1.2.2.1 主要接口

```
// 加密后数据的长度
public let SHA224_DIGEST_LENGTH: Int64 = 28
```

###### class SHA224CTX

```
/*
 * 初始化 SHA224CTX 
 */
public init()
```

##### 1.2.2.2 全局函数

```
/*
 * 内部进行加密运算
 * 
 * 参数 c - 初始化 SHA224CTX
 * 参数 data - 加密的数据
 * 返回值 Unit
 */
public func sha224Update(c: SHA224CTX, data: Array<UInt8>): Unit

/*
 * 输出加密后的数据
 * 
 * 参数 md - 加密后数据
 * 参数 c - 初始化 SHA224CTX
 * 返回值 Unit
 */
public func sha224Final(md: Array<UInt8>, c: SHA224CTX): Unit

/*
 * 加密数据
 * 
 * 参数 data - 加密的数据
 * 参数 md - 加密后的数据
 * 返回值 Unit
 */
public func sha224(data: Array<UInt8>, md: Array<UInt8>): Unit
```
##### 1.2.2.3 内部接口 

SHA256 和 SHA224 公用，但是该接口对用户不感知

```
public struct SHA256_CTX
```


##### 1.2.2.4 示例

```
from crypto4cj import sha224cj.*
from encoding import hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(SHA224_DIGEST_LENGTH, item: 0)
    var result: String = String(Array<Char>(SHA224_DIGEST_LENGTH * 2 + 1, item: '0'))
    var arr: Array<UInt8> = "helloworld".toArray()
    sha224(arr, md)
    result = toHexString(md)
    if(result != "b033d770602994efa135c5248af300d81567ad5b59cec4bccbf15bcc") {
        return -1
    }
    return 0
}


```
运行结果如下：

```cangjie
0
```

#### 1.2.3 SHA256

##### 1.2.3.1 主要接口

```
// 加密后数据的长度
public let SHA256_DIGEST_LENGTH: Int64 = 32
```

###### class SHA256CTX

```
/*
 * 初始化 SHA256CTX 
 */
public init()
```

##### 1.2.3.2 全局函数

```
/*
 * 内部进行加密运算
 * 
 * 参数 c - 初始化 SHA256CTX
 * 参数 data - 加密的数据
 * 返回值 Unit
 */
public func sha256Update(c: SHA256CTX, data: Array<UInt8>): Unit

/*
 * 输出加密后的数据
 * 
 * 参数 md - 加密后数据
 * 参数 c - 初始化 SHA256CTX
 * 返回值 Unit
 */
public func sha256Final(md: Array<UInt8>, c: SHA256CTX): Unit

/*
 * 加密数据
 * 
 * 参数 data - 加密的数据
 * 参数 md - 加密后的数据
 * 返回值 Unit
 */
public func sha256(data: Array<UInt8>, md: Array<UInt8>): Unit
```

##### 1.2.3.3 示例

```
from crypto4cj import sha256cj.*
from encoding import hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(SHA256_DIGEST_LENGTH, item: 0)
    var result: String = String(Array<Char>(SHA256_DIGEST_LENGTH * 2 + 1, item: '0'))  
    var arr: Array<UInt8> = "helloworld".toArray()
    sha256(arr, md)
    result = toHexString(md)
    if(result != "936a185caaa266bb9cbe981e9e05cb78cd732b0b3280eb944412bb6f8f8f07af") {
        return -1
    }
    return 0
}
```
运行结果如下：

```cangjie
0
```

#### 1.2.4 SHA384

##### 1.2.4.1 主要接口

```
// 加密后数据的长度
public let SHA384_DIGEST_LENGTH: Int64 = 48
```

###### class SHA384CTX

```
/*
 * 初始化 SHA384CTX 
 */
public init()
```

##### 1.2.4.2 全局函数


```
/*
 * 内部进行加密运算
 * 
 * 参数 c - 初始化 SHA384CTX
 * 参数 data - 加密的数据
 * 返回值 Unit
 */
public func sha384Update(c: SHA384CTX, data: Array<UInt8>): Unit

/*
 * 输出加密后的数据
 * 
 * 参数 md - 加密后数据
 * 参数 c - 初始化 SHA384CTX
 * 返回值 Unit
 */
public func sha384Final(md: Array<UInt8>, c: SHA384CTX): Unit

/*
 * 加密数据
 * 
 * 参数 data - 加密的数据
 * 参数 md - 加密后的数据
 * 返回值 Unit
 */
public func sha384(data: Array<UInt8>, md: Array<UInt8>): Unit
```
##### 1.2.4.3 内部接口

SHA384 和 SHA512 公用，但是该接口对用户不感知

```
public struct SHA512_CTX
```

##### 1.2.4.4 示例

```
from crypto4cj import sha384cj.*
from encoding import hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(SHA384_DIGEST_LENGTH, item: 0)
    var result: String = String(Array<Char>(SHA384_DIGEST_LENGTH * 2 + 1, item: '0'))
    var arr: Array<UInt8> = "helloworld".toArray()
    sha384(arr, md)
    result = toHexString(md)
    if(result != "97982a5b1414b9078103a1c008c4e3526c27b41cdbcf80790560a40f2a9bf2ed4427ab1428789915ed4b3dc07c454bd9") {
        return -1
    }
    return 0
}
```
运行结果如下：

```cangjie
0
```

#### 1.2.5 SHA512

##### 1.2.5.1 主要接口

```
// 加密后数据的长度
public let SHA512_DIGEST_LENGTH: Int64 = 64
```

###### class SHA512CTX

```
/*
 * 初始化 SHA512CTX 
 */
public init()
```

##### 1.2.5.2 全局函数

```
/*
 * 内部进行加密运算
 * 
 * 参数 c - 初始化 SHA512CTX
 * 参数 data - 加密的数据
 * 返回值 Unit
 */
public func sha512Update(c: SHA512CTX, data: Array<UInt8>): Unit 

/*
 * 输出加密后的数据
 * 
 * 参数 md - 加密后数据
 * 参数 c - 初始化 SHA512CTX
 * 返回值 Unit
 */
public func sha512Final(md: Array<UInt8>, c: SHA512CTX): Unit

/*
 * 加密数据
 * 
 * 参数 data - 加密的数据
 * 参数 md - 加密后的数据
 * 返回值 Unit
 */
public func sha512(data: Array<UInt8>, md: Array<UInt8>): Unit
```

##### 1.2.5.3 示例

```
from crypto4cj import sha512cj.*
from encoding import hex.*

main() {    
    var md: Array<UInt8> = Array<UInt8>(SHA512_DIGEST_LENGTH, item: 0)
    var result: String = String(Array<Char>(SHA512_DIGEST_LENGTH * 2 + 1, item: '0'))
    var arr: Array<UInt8> = "helloworld".toArray()
    sha512(arr, md)
    result = toHexString(md)
    if(result != "1594244d52f2d8c12b142bb61f47bc2eaf503d6d9ca8480cae9fcf112f66e4967dc5e8fa98285e36db8af1b8ffa8b84cb15e0fbcf836c3deb803c13f37659a60") {
        return -1
    }
    return 0
}
```
运行结果如下：

```cangjie
0
```

### 1.3 HMAC

HMAC 是密钥相关的 哈希运算消息认证码（Hash-based Message Authentication Code），HMAC 运算利用 哈希算法 (SHA1、SHA224、SHA256、SHA384、SHA512、MD5)，以 一个密钥 和 一个消息 为输入，生成一个 消息摘要 作为 输出。

支持多数据和单数据对SHA1、 SHA224 、SHA2567、 SHA384、 SHA512、 MD5的摘要类型进行摘要

#### 1.3.1 主要接口

##### enum AlgorithmType

HMAC 摘要类型

```cangjie
public enum AlgorithmType <: ToString{
    | Sha1		
    | Sha224		
    | Sha256		
    | Sha384		
    | Sha512	
    | Md5

    /*
     * 获取各类型摘要计算后值
     *
     * 返回值 Int32 - 返回各个类型的摘要计算值
     */
    public func getBits(): Int32
}
```
##### class HMACCJ

```
public class HMACCJ {

    /*
     * 初始化 HMACCJ
     */
    public init()

    /*
     * hmac 摘要计算初始化
     * 
     * 参数 key - 密钥
     * 参数 algorithm - 摘要类型
     * 返回值 Unit 
     */
    public func hmacInit(key: Array<UInt8>, algorithm: AlgorithmType): Unit

    /*
     * 进行摘要计算，该函数可运行多次，对多个数据摘要
     * 
     * 参数 data - 需要做 HMAC 运算的数据
     * 返回值 Unit 
     */
    public func hmacUpdate(data: Array<UInt8>): Unit

    /*
     * 进行摘要计算，配合 hmacInit、 hmacUpdate 一起使用
     * 
     * 参数 md - 存放 HMAC 值
     * 返回值 Unit 
     */
    public func hmacFinal(md: Array<UInt8>): Unit

}
```

#### 1.3.2 全局函数

```cangjie
    /*
     * 总的摘要算法
     * 
     * 参数 algorithm - 摘要类型
     * 参数 key - 密钥
     * 参数 data - 需要做 HMAC 运算的数据
     * 参数 md - 存放 HMAC 值
     * 返回值 Unit
     */
    public func hmac(algorithm: AlgorithmType, key: Array<UInt8>, data: Array<UInt8>, md: Array<UInt8>): Unit
```

#### 1.3.3 示例

##### hmac 使用

代码如下：

```cangjie
from crypto4cj import hmaccj.*
from encoding import hex.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.Md5
    var key: Array<UInt8> = "test1280".toArray()
    var data: Array<UInt8> = "0123456789ABCDEF".toArray()
    var md: Array<UInt8> = Array<UInt8>(16, item: 0)

    hmac(algorithm, key, data, md)

    if(toHexString(md) != "5539dccd74dffdb0c671cc88c930bc25") {
        return -1
    }
    return 0
}
```

运行结果如下：

```cangjie
0
```
##### HMACCJ 使用

代码如下：

```cangjie
from crypto4cj import hmaccj.*
from encoding import hex.*
from std import collection.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.Md5
    var key: Array<UInt8> = "test1280".toArray()
    var data: Array<UInt8> = "0123456789ABCDEF".toArray()
    var resArr: ArrayList<String> = ArrayList<String>()
    let arr: Array<AlgorithmType> = [AlgorithmType.Sha1, AlgorithmType.Sha224, AlgorithmType.Sha256, AlgorithmType.Sha384, AlgorithmType.Sha512, AlgorithmType.Md5]
    for(i in 0..arr.size) {
       var res = hmacFunc(arr[i], key, data, arr[i].getBits()) 
       resArr.append(res)
    }
    
    let ret: Array<String> = ["e665c280cf27dacd1f1b6b053cb307f32ee32fd0", "e72c400c02606686be2a8f7b75dd30234944ba55d7ac60953e848609", "b75ddc670bb8c75296d3207bfa8549df81ba3ef33500593c9d644a03dbcc1e0d", "809f4653a5cc87ac82eaf3b95d7351406034198c13353b6c6cab8878c3ea2f1c607d5593b635e2d9718e95ba900f2939", "44f986af4ca102bfa133e7135994173e120399078e4fdbf2363c4ac975cc3ff67cbe235c7e3667a6120827118dc3ac8e54c949d7f6fdacc704cdf86b1c13a530", "5539dccd74dffdb0c671cc88c930bc25"]
    if(resArr.toArray() != ret) {
        return -1
    }
    return 0
}

func hmacFunc(algorithm: AlgorithmType, key: Array<UInt8>, data: Array<UInt8>, len: Int32): String {
    var md: Array<UInt8> = Array<UInt8>(Int64(len), item: 0)
    let hmac = HMACCJ()
    hmac.hmacInit(key, algorithm)
    hmac.hmacUpdate(data)
    hmac.hmacFinal(md)
    return toHexString(md)
}
```

运行结果如下：

```cangjie
0
```

## 2 提供RC2、 RC4 、AES对称加密算法

前置条件：NA 

场景：
1. 支持对称加密算法。

约束：RC2密钥长度一般16字节，加密块长度8字节；AES加密块长度16字节

性能： 支持版本几何性能持平

可靠性： NA

### 2.1 RC2

RC2 是一种对称加密算法，所见到的安全解决方案中，使用 RC2 的算法不多，从资料上看，RC2 算法可以替代 DES 算法，而且计算速度快，能在 16 位计算机上实现，密钥长度从 1 到 128 字节都可以。一般采用 16 字节，计算的数据块为 8 字节。

支持 ecb、cbc、cfb64、ofb64 加解密

#### 2.1.1 主要接口

**<font color='red'> 注意： </font>**
- RC2 一般采用 16 字节，计算的数据块为 8 字节，不足位补 `\0`，输出缓存区为一个块长 8 字节
- 偏移量每次加解密操作需要重新赋值
- 密钥长度从 1 到 128 字节都可以，一般采用 16 字节。
- 加解密必须设置密钥

```
// 加密标识 1
public let RC2_ENCRYPT: Int32 = 1
// 解密标识 0
public let RC2_DECRYPT: Int32 = 0
// 加密块长
public let RC2_BLOCK: Int32 = 8
// 密钥长度
public let RC2_KEY_LENGTH: Int32 = 16
```

##### class RC2KEY

RC2KEY 类

```cangjie
public class RC2KEY {
    /*
     * 初始化 RC2KEY
     */
    public init()
}
```

#### 2.1.2 全局函数

```cangjie
/*
 * 设置密钥
 * 
 * 参数 key - RC2 的密钥类
 * 参数 data - 密钥数据，不能为空
 * 参数 bits - 密钥数据的位数
 * 返回值 Unit
 */
public func rc2SetKey(key: RC2KEY, data: Array<UInt8>, bits: Int32): Unit 

/*
 * RC2 ecb 加解密计算
 * 
 * 参数 inside - 输入数据，一个块的长度 8
 * 参数 out - 输出缓存区，一个块的长度 8
 * 参数 key - RC2 的密钥类
 * 参数 enc - 加密/解密模式, 加密：RC2_ENCRYPT， 解密：RC2_DECRYPT
 * 返回值 Unit
 */
public func rc2EcbEncrypt(inside: Array<UInt8>, out: Array<UInt8>, key: RC2KEY, enc: Int32): Unit

/*
 * RC2 cbc加密/解密计算；
 * 
 * 参数 inside - 输入数据，一个块的长度 8
 * 参数 out - 输出缓存区，一个块的长度 8
 * 参数 ks - RC2 的密钥类
 * 参数 iv - 初始化向量
 * 参数 enc - 加密/解密模式, 加密：RC2_ENCRYPT， 解密：RC2_DECRYPT
 * 返回值 Unit
 */
public func rc2CbcEncrypt(inside: Array<UInt8>, out: Array<UInt8>, ks: RC2KEY, iv: Array<UInt8>, enc: Int32): Unit

/*
 * RC2的cfb64 加密/解密计算
 * 
 * 参数 inside - 输入数据，一个块的长度 8
 * 参数 out - 输出缓存区，一个块的长度 8
 * 参数 schedule - RC2 的密钥类
 * 参数 ivec - 初始化向量
 * 参数 num - ivec 索引
 * 参数 enc - 加密/解密模式, 加密：RC2_ENCRYPT， 解密：RC2_DECRYPT
 * 返回值 Unit
 */
public func rc2Cfb64Encrypt(inside: Array<UInt8>, out: Array<UInt8>, schedule: RC2KEY, ivec: Array<UInt8>, num: Int32, enc: Int32): Unit

/*
 * RC2的ofb64 加密
 * 
 * 参数 inside - 输入数据，一个块的长度 8
 * 参数 out - 输出缓存区，一个块的长度 8
 * 参数 schedule - RC2 的密钥类
 * 参数 ivec - 初始化向量
 * 参数 num - ivec 索引（ 0<= num < RC2_BLOCK）
 * 返回值 Unit
 */
public func rc2Ofb64Encrypt(inside: Array<UInt8>, out: Array<UInt8>, schedule: RC2KEY, ivec: Array<UInt8>, num: Int32): Unit
```

#### 2.1.3 示例

```
from crypto4cj import rc2cj.*
from crypto4cj import utils.*
from encoding import base64.*
from encoding import hex.*
from std import collection.*
from std import math.*

main() {    
    var rc2key = RC2KEY()
    var keys: String = "1234567896465451"
    var datas: String = "helloword"
    var res: Array<UInt8> = Array<UInt8>(8, item: 0)
    rc2SetKey(rc2key, keys.toArray(), 0)

    // 编码
    var inside: Array<UInt8> = datas.toArray()
    var insides2: ArrayList<Array<UInt8>> = arrayTo2Array(inside, 8)
    var a: ArrayList<UInt8> = ArrayList<UInt8>()
    for(i in 0..insides2.size) { 
        rc2EcbEncrypt(insides2[i], res, rc2key, RC2_ENCRYPT)
        var b = res
        a.appendAll(b)
    }
    var resultE = toHexString(a.toArray())
    if(resultE != "97d61c569253660da654fb13588f9c84") {
        return -1
    }

    // 解码
    var deRes: Array<UInt8> = Array<UInt8>(8, item: 0)
    var deData = fromHexString(resultE).getOrThrow()
    var insides3: ArrayList<Array<UInt8>> = arrayTo2Array(deData, 8)
    var c: ArrayList<UInt8> = ArrayList<UInt8>() 
    for(i in 0..insides3.size) { 
        rc2EcbEncrypt(insides3[i], deRes, rc2key, RC2_DECRYPT)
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
运行结果如下：

```cangjie
0
```

### 2.2 RC4 

RC4（Ron Rivest Cipher 4）是一种流加密算法，密钥长度可变。它加解密使用相同的密钥，属于对称加密算法，是使用最广泛的序列密码。RC4 是一种基于非线性数据表变换的序列密码。它以一个足够大的数据表（S盒）为基础，对表进行非线性变换，产生非线性的密钥流序列。它是一个可变密钥长度、面向字节操作的序列密码，该算法以随机置换作为基础。

支持 rc4 加解密

#### 2.2.1 主要接口

##### class RC4KEY

RC4KEY 类

```cangjie
public class RC4KEY {
    /*
     * 初始化 RC4KEY
     */
    public init()
}
```

#### 2.2.2 全局函数

```cangjie
/*
 * 设置密钥
 * 
 * 参数 key - RC4 的密钥类
 * 参数 data - 密钥数据
 * 返回值 Unit
 */
public func rc4SetKey(key: RC4KEY, data: Array<UInt8>): Unit 

/*
 * RC4 加解密计算
 * 
 * 参数 key - key 值
 * 参数 indata - 加密的数据
 * 参数 outdata - 加解密后的数据
 * 返回值 Unit
 */
public func rc4(key: RC4KEY, indata: Array<UInt8>, outdata: Array<UInt8>): Unit
```

#### 2.1.3 示例

```
from crypto4cj import rc4cj.*
from encoding import base64.*
from std import collection.*
from std import math.*

main() {    
    var keys: Array<UInt8> = "1234567891111111".toArray()
    var indata: Array<UInt8> = "helloword".toArray()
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
运行结果如下：

```cangjie
0
```


### 2.3 AES

密码学中的高级加密标准（Advanced Encryption Standard，AES），又称 Rijndael加密法，是美国联邦政府采用的一种区块加密标准。这个标准用来替代原先的DES，已经被多方分析且广为全世界所使用。经过五年的甄选流程，高级加密标准由美国国家标准与技术研究院（NIST）于2001年11月26日发布于FIPS PUB 197，并在2002年5月26日成为有效的标准。2006年，高级加密标准已然成为对称密钥加密中最流行的算法之一。

支持 aes、ecb、cbc、cfb128、cfb1、cfb8、ofb128、Ige、bilge、wrap、unwrap 加解密

**<font color='red'> 注意： </font>**
- AES 计算的数据块一般为 16 字节(或16字节的倍数)，不足位补`\0`
- 调用加密函数之前，必须先设置加密key:aesSetEncryptKey
- 调用解密函数之前，必须先设置解密key:aesSetDecryptKey
- 对于 aesCbcEncrypt 加密解密，每次调用前必须先初始化 ivec 向量, ivec 一般为 16 字节
- 密码长度支持 128/192/256 bits

#### 2.3.1 主要接口

```
// 加密标识 1 
public let AES_ENCRYPT: Int32 = 1
// 解密标识 0
public let AES_DECRYPT: Int32 = 0
// 加密块长
public let AES_BLOCK_SIZE: Int32 = 16
```

##### class AESKEY

```
/*
 * 初始化 AESKEY 
 */
public init()
```

#### 2.3.2 全局函数

**<font color='red'> 注意： </font>**
- userKey 长度 16、24、32
- bits 长度 对应为 128、192、256
- 加解密密钥需相同

##### func aesSetEncryptKey

```
/*
 * 设置加密密钥
 * 
 * 参数 userKey - 密钥，必须为 16、24、32
 * 参数 bits - 密钥位数，与 userKey ，对应为 128、192、256
 * 参数 key - AESKEY
 * 返回值 Unit
 */
public func aesSetEncryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Unit
```

##### func aesSetDecryptKey

```
/*
 * 设置解密密钥（加解密的参数需一致）
 * 
 * 参数 userKey - 密钥，必须为 16、24、32
 * 参数 bits - 密钥位数，与 userKey ，对应为 128、192、256
 * 参数 key - AESKEY
 * 返回值 Unit
 */
public func aesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Unit
```

##### func aesEncrypt

**<font color='red'> 注意： </font>**
- AES 计算的数据块一般为 16 字节(或16字节的倍数)，不足位补`\0`, 输出缓存区为一个数据块长 16 字节

```
/*
 * 加密数据
 * 
 * 参数 inside - 加密数据,一个数据块长 16 字节
 * 参数 outside - 输出缓存区,一个数据块长 16 字节
 * 参数 key - AESKEY
 * 返回值 Unit 
 */
public func aesEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY): Unit
```
##### func aesDecrypt

**<font color='red'> 注意： </font>**
- AES 计算的数据块一般为 16 字节(或16字节的倍数)，不足位补`\0`,输出缓存区为一个数据块长 16 字节

```
/*
 * 解密数据
 * 
 * 参数 inside - 解密数据,一个数据块长 16 字节
 * 参数 outside - 输出缓存区,一个数据块长 16 字节
 * 参数 key - AESKEY
 * 返回值 Unit 
 */
public func aesDecrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY): Unit
```

##### func aesEcbEncrypt

**<font color='red'> 注意： </font>**
- AES 计算的数据块一般为 16 字节(或16字节的倍数)，不足位补`\0`,输出缓存区为一个数据块长 16 字节

```
/*
 * 加解密数据
 * 
 * 参数 inside - 输入数据,一个数据块长 16 字节
 * 参数 outside - 输出缓存区,一个数据块长 16 字节
 * 参数 key - AESKEY
 * 参数 enc - 加解密参数，加密： AES_ENCRYPT = 1，解密：AES_DECRYPT = 0
 * 返回值 Unit 
 */
public func aesEcbEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, enc: Int32): Unit
```

##### func aesCbcEncrypt

**<font color='red'> 注意： </font>**
- AES 计算的数据块一般为 16 字节(或16字节的倍数)，不足位补`\0`,输出缓存区为一个数据块长 16 字节
- 对于加密解密，ivec 会更新，故每次调用前必须先初始化 ivec 向量, ivec 必须是 16 字节

```
/*
 * 加解密数据
 * 
 * 参数 inside - 输入数据,一个数据块长 16 字节
 * 参数 outside - 输出缓存区,一个数据块长 16 字节
 * 参数 key - AESKEY
 * 参数 ivec - 初始向量
 * 参数 enc - 加解密参数，加密： AES_ENCRYPT = 1，解密：AES_DECRYPT = 0
 * 返回值 Unit 
 */
public func aesCbcEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit
```
##### func aesCfb128Encrypt

**<font color='red'> 注意： </font>**
- CFB128 模式加密和解密均使用 <b>aesSetEncryptKey</b>，这一点比较反常，务必记住。
- CFB128 模式可一次性加解密。
- 对于加密解密，ivec 会更新，每次调用前必须先初始化 ivec 向量, ivec 必须是 16 字节
- CFB128 单词中的 128 属于 cfb 模式中加解密时分组继续分段的段的大小，与密钥 128 无关

```
/*
 * 加解密数据
 * 
 * 参数 inside - 输入数据，长度任意
 * 参数 outside - 输出数据，长度与输入数据相等
 * 参数 key - AESKEY
 * 参数 ivec - 可读写的一块内存。长度必须是16字节。
 * 参数 enc - 加解密参数，加密： AES_ENCRYPT = 1，解密：AES_DECRYPT = 0
 * 返回值 Unit 
 */
public func aesCfb128Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit
```

##### func aesCfb1Encrypt

**<font color='red'> 注意： </font>**
- CFB1 模式加密和解密均使用 <b>aesSetEncryptKey</b>，这一点比较反常，务必记住。
- CFB1 模式可一次性加解密。
- 对于加密解密，ivec 会更新，每次调用前必须先初始化 ivec 向量, ivec 必须是 16 字节
- CFB1 单词中的 1 属于 cfb 模式中加解密时分组继续分段的段的大小，与密钥 128 无关

```
/*
 * 加解密数据
 * 
 * 参数 inside - 输入数据，长度任意
 * 参数 outside - 输出数据，长度与输入数据相等
 * 参数 key - AESKEY
 * 参数 ivec - 可读写的一块内存。长度必须是16字节。
 * 参数 enc - 加解密参数，加密： AES_ENCRYPT = 1，解密：AES_DECRYPT = 0
 * 返回值 Unit 
 */
public func aesCfb1Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit
```

##### func aesCfb8Encrypt

**<font color='red'> 注意： </font>**
- CFB8 模式加密和解密均使用 <b>aesSetEncryptKey</b>，这一点比较反常，务必记住。
- CFB8 模式可一次性加解密。
- 对于加密解密，ivec 会更新，每次调用前必须先初始化 ivec 向量, ivec 必须是 16 字节
- CFB8 单词中的 8 属于 cfb 模式中加解密时分组继续分段的段的大小，与密钥 128 无关

```
/*
 * 加解密数据
 * 
 * 参数 inside - 输入数据，长度任意
 * 参数 outside - 输出数据，长度与输入数据相等
 * 参数 key - AESKEY
 * 参数 ivec - 可读写的一块内存。长度必须是16字节。
 * 参数 enc - 加解密参数，加密： AES_ENCRYPT = 1，解密：AES_DECRYPT = 0
 * 返回值 Unit 
 */
public func aesCfb8Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit
```

##### func aesOfb128Encrypt

**<font color='red'> 注意： </font>**
- OFB128 模式加密和解密均使用 <b>aesSetEncryptKey</b>，这一点比较反常，务必记住。
- OFB128 模式可一次性加解密。
- 对于加密解密，ivec 会更新，每次调用前必须先初始化 ivec 向量, ivec 必须是 16 字节。
- aesOfb128Encrypt函数既是加密，又是解密。当 inside 为明文时，执行的是加密操作；当 inside 为密文时，执行的是解密操作。
- OFB128 单词中的 128 属于 Ofb 模式中加解密时分组继续分段的段的大小，与密钥 128 无关

```
/*
 * 加解密数据
 * 
 * 参数 inside - 输入数据，长度任意
 * 参数 outside - 输出数据，长度与输入数据相等
 * 参数 key - AESKEY
 * 参数 ivec - 可读写的一块内存。长度必须是16字节。
 * 返回值 Unit 
 */
public func aesOfb128Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>): Unit
```

##### func aesIgeEncrypt

**<font color='red'> 注意： </font>**
- 可一次性加解密。
- 对于加密解密，ivec 会更新，每次调用前必须先初始化 ivec 向量, ivec 必须是 32(加密数据块的 2 倍) 字节。
- 输入数据长度必须是 16 的整数倍

```
/*
 * 加解密数据
 * 
 * 参数 inside - 输入数据，长度必须是 16 的整数倍
 * 参数 outside - 输出数据，长度与输入数据相等
 * 参数 key - AESKEY
 * 参数 ivec - 可读写的一块内存。长度必须是 32 字节（加密数据块的 2 倍）。
 * 参数 enc - 加解密参数，加密： AES_ENCRYPT = 1，解密：AES_DECRYPT = 0
 * 返回值 Unit 
 */
public func aesIgeEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit
```

##### func aesBiIgeEncrypt

**<font color='red'> 注意： </font>**
- 可一次性加解密。
- 对于加密解密，ivec 会更新，每次调用前必须先初始化 ivec 向量, ivec 必须是 64(加密数据块的 4 倍) 字节。
- 输入数据长度必须是 16 的整数倍

```
/*
 * 加解密数据
 * 
 * 参数 inside - 输入数据，长度必须是 16 的整数倍
 * 参数 outside - 输出数据，长度与输入数据相等
 * 参数 key - AESKEY
 * 参数 ivec - 可读写的一块内存。长度必须是 64 字节（加密数据块的 4 倍）。
 * 参数 enc - 加解密参数，加密： AES_ENCRYPT = 1，解密：AES_DECRYPT = 0
 * 返回值 Unit 
 */
public func aesBiIgeEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit
```

##### func aesWrapEncrypt

**<font color='red'> 注意： </font>**
- 需设置加密密钥
- ivec 偏移量必须为 8 字节
- 输入数据长度必须是 8 的整数倍，且 大于等于 16 位
- 最小输出缓存区长度 = 输入数据长度 + 8

```
/*
 * 加解密数据
 * 
 * 参数 key - AESKEY
 * 参数 ivec - 长度必须是 8 字节
 * 参数 outside - 输出数据，等于 输入数据长度 + 8
 * 参数 inside - 输入数据，长度必须是 8 的整数倍，且 大于等于 16 位
 * 返回值 Unit 
 */
public func aesWrapEncrypt(key: AESKEY, ivec: Array<UInt8>, outside: Array<UInt8>, inside: Array<UInt8>): Unit
```

##### func aesUnWrapEncrypt

**<font color='red'> 注意： </font>**
- 需设置解密密钥
- ivec 偏移量必须为 8 字节
- 输入数据长度必须是 8 的整数倍，且 大于等于 24 位
- 最小输出缓存区长度 = 输入数据长度 - 8

```
/*
 * 加解密数据
 * 
 * 参数 key - AESKEY
 * 参数 ivec - 长度必须是 8 字节
 * 参数 outside - 输出数据，等于 输入数据长度 + 8
 * 参数 inside - 输入数据，长度必须是 8 的整数倍，且 大于等于 24 位
 * 返回值 Unit 
 */
public func aesUnWrapEncrypt(key: AESKEY, ivec: Array<UInt8>, outside: Array<UInt8>, inside: Array<UInt8>): Unit
```

#### 2.3.3 示例

#### 2.3.3.1 AES 加解密

```
from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import hex.*
from std import collection.*
from std import unicode.*

main() {    
    var keys: Array<UInt8> = "1234567812345678".toArray()
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalg".toArray()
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
运行结果如下：

```cangjie
0
```
#### 2.3.3.2 AES ECB 模式加解密

```
from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import hex.*
from std import collection.*
from std import unicode.*

main() {    
    var keys: Array<UInt8> = "1234567812345678".toArray()
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalg".toArray()
    var encodeRes = aesEncode(inside, keys)
    println(toHexString(encodeRes))
    if(toHexString(encodeRes) != "7da4e06948c190ecf633625517c1e7cbd40afb1fbe2dd55438c8f806c1c549d5") {
        return -1
    }

    var decodeRes = aesDecode(encodeRes, keys)
    println(String.fromUtf8(decodeRes))

    if(!String.fromUtf8(decodeRes).contains("skfhafahglkahglahglkahgalg")) {
        return -1
    }
    return 0
}

func aesEncode(inside: Array<UInt8>, keys: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)

    aesSetEncryptKey(keys, 128, key)

    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesEcbEncrypt(data[i], outside, key, AES_ENCRYPT)
        res.appendAll(outside)
    }   
    return res.toArray()
}

func aesDecode(inside: Array<UInt8>, keys: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)

    aesSetDecryptKey(keys, 128, key)

    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesEcbEncrypt(data[i], outside, key, AES_DECRYPT)
        res.appendAll(outside)
    }   
    return res.toArray()
}
```
运行结果如下：

```cangjie
0
```
#### 2.3.3.3 AES CBC 模式加解密

```
from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

main() { 
    var keys: Array<UInt8> = "1234567812345678".toArray()
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalgfssffe".toArray()
    var ivec: Array<UInt8> = "0000000000000000".toArray()
    var encodeRes = aesEncode(inside, keys,ivec)
    println(toBase64String(encodeRes))
    if(toBase64String(encodeRes) != "PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw=") {
        return -1
    }
    ivec = "0000000000000000".toArray()
    var decodeRes = aesDecode(encodeRes, keys, ivec)
    println(String.fromUtf8(decodeRes))

    if(!String.fromUtf8(decodeRes).contains("skfhafahglkahglahglkahgalgfssffe")) {
        return -1
    }
    return 0
}

func aesEncode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)

    aesSetEncryptKey(keys, 128, key)

    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesCbcEncrypt(data[i], outside, key, ivec, AES_ENCRYPT)
        res.appendAll(outside)
    }   
    return res.toArray()
}

func aesDecode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)

    aesSetDecryptKey(keys, 128, key)

    var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
    var res: ArrayList<UInt8> = ArrayList<UInt8>()
    for( i in 0..data.size ) {
        aesCbcEncrypt(data[i], outside, key, ivec, AES_DECRYPT)
        res.appendAll(outside)
    }   
    return res.toArray()
}
```
运行结果如下：

```cangjie
0
```
#### 2.3.3.4 AES CFB1 模式加解密

```
from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

main() { 
    var keys: Array<UInt8> = "1234567812345678".toArray()
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalgfssfferere".toArray()
    var ivec: Array<UInt8> = "0000000000000000".toArray()
    var encodeRes = aesEncode(inside, keys, ivec)
    println(toBase64String(encodeRes))
    if(toBase64String(encodeRes) != "1Y5gMokZ2hcubeO7YNXU2kAhnIpH3ahaqB+9j2IUJGyhQutQ") {
        return -1
    }
    ivec = "0000000000000000".toArray()
    var decodeRes = aesDecode(encodeRes, keys, ivec)
    println(String.fromUtf8(decodeRes))

    if(!String.fromUtf8(decodeRes).contains("skfhafahglkahglahglkahgalgfssffe")) {
        return -1
    }
    return 0
}

func aesEncode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(inside.size), item: 0)
    aesSetEncryptKey(keys, 128, key)
    aesCfb1Encrypt(inside, outside, key, ivec, AES_ENCRYPT)
    return outside
}

func aesDecode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(inside.size), item: 0)
    aesSetEncryptKey(keys, 128, key)
    aesCfb1Encrypt(inside, outside, key, ivec, AES_DECRYPT) 
    return outside
}
```
运行结果如下：

```cangjie
0
```

#### 2.3.3.4 AES CFB8 模式加解密

```
from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

main() { 
    var keys: Array<UInt8> = "1234567812345678".toArray()
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalgfssfferere".toArray()
    var ivec: Array<UInt8> = "0000000000000000".toArray()
    var encodeRes = aesEncode(inside, keys, ivec)
    println(toBase64String(encodeRes))
    if(toBase64String(encodeRes) != "hYSPxRtNieJaVc6eXsnBMDXljS/Z3peT7jojbC1FczdwUSkI") {
        return -1
    }
    ivec = "0000000000000000".toArray()
    var decodeRes = aesDecode(encodeRes, keys, ivec)
    println(String.fromUtf8(decodeRes))

    if(!String.fromUtf8(decodeRes).contains("skfhafahglkahglahglkahgalgfssffe")) {
        return -1
    }
    return 0
}

func aesEncode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(inside.size), item: 0)
    aesSetEncryptKey(keys, 128, key)
    aesCfb8Encrypt(inside, outside, key, ivec, AES_ENCRYPT)
    return outside
}

func aesDecode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(inside.size), item: 0)
    aesSetEncryptKey(keys, 128, key)
    aesCfb8Encrypt(inside, outside, key, ivec, AES_DECRYPT) 
    return outside
}
```
运行结果如下：

```cangjie
0
```

#### 2.3.3.4 AES CFB128 模式加解密

```
from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

main() { 
    var keys: Array<UInt8> = "1234567812345678".toArray()
    var inside: Array<UInt8> = "skfhafahglkahglahglkahgalgfssfferere".toArray()
    var ivec: Array<UInt8> = "0000000000000000".toArray()
    var encodeRes = aesEncode(inside, keys, ivec)
    println(toBase64String(encodeRes))
    if(toBase64String(encodeRes) != "hfVvS7lCH4cmEQEZ/C0nWAfR7inTafY4AZmJImhQJU7VczaF") {
        return -1
    }
    ivec = "0000000000000000".toArray()
    var decodeRes = aesDecode(encodeRes, keys, ivec)
    println(String.fromUtf8(decodeRes))

    if(!String.fromUtf8(decodeRes).contains("skfhafahglkahglahglkahgalgfssffe")) {
        return -1
    }
    return 0
}

func aesEncode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(inside.size), item: 0)
    aesSetEncryptKey(keys, 128, key)
    aesCfb128Encrypt(inside, outside, key, ivec, AES_ENCRYPT)
    return outside
}

func aesDecode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
    var key = AESKEY()
    var outside: Array<UInt8> = Array<UInt8>(Int64(inside.size), item: 0)
    aesSetEncryptKey(keys, 128, key)
    aesCfb128Encrypt(inside, outside, key, ivec, AES_DECRYPT) 
    return outside
}
```
运行结果如下：

```cangjie
0
```


### 2.4 支持设置填充模式的 AES

#### 2.4.1 主要接口

##### class AES

加密和解密密钥 key 和偏移量 iv不能使用同一个变量。

填充方式 padding 可选值如下：

```
public let EVP_PADDING_NO: Int32 = 0        // 只能加解密长度为16倍数的数据
public let EVP_PADDING_PKCS7: Int32 = 1     // 安全填充方式，最后一组缺几个字节就填充几
public let EVP_PADDING_ISO7816_4: Int32 = 2 // 安全填充方式
public let EVP_PADDING_ANSI923: Int32 = 3
public let EVP_PADDING_ISO10126: Int32 = 4  //最后一个字节是填充的字节数，其他全部随机数
public let EVP_PADDING_ZERO: Int32 = 5      // 补0，如果原数据长度恰好是16的倍数，也要补16个0
```

```
public class AES {
    // 密钥长度16字节
    public static let aes128Ecb: CIPHER
    public static let aes128Cbc: CIPHER
    public static let aes128Cfb1: CIPHER
    public static let aes128Cfb8: CIPHER
    public static let aes128Cfb128: CIPHER
    public static let aes128ofb: CIPHER
    public static let aes128ctr: CIPHER
    public static let aes128ccm: CIPHER
    public static let aes128gcm: CIPHER
    public static let aes128xts: CIPHER
    public static let aes128wrap: CIPHER
    public static let aes128wrapPad: CIPHER
    public static let aes128CbcHmacSha1: CIPHER
    public static let aes128CbcHmacSha256: CIPHER

    // 密钥长度24字节
    public static let aes192Ecb: CIPHER
    public static let aes192Cbc: CIPHER
    public static let aes192Cfb1: CIPHER
    public static let aes192Cfb8: CIPHER
    public static let aes192Cfb128: CIPHER
    public static let aes192ofb: CIPHER
    public static let aes192ctr: CIPHER
    public static let aes192ccm: CIPHER
    public static let aes192gcm: CIPHER
    public static let aes192wrap: CIPHER
    public static let aes192wrapPad: CIPHER

    // 密钥长度32字节
    public static let aes256Ecb: CIPHER
    public static let aes256Cbc: CIPHER
    public static let aes256Cfb1: CIPHER
    public static let aes256Cfb8: CIPHER
    public static let aes256Cfb128: CIPHER
    public static let aes256ofb: CIPHER
    public static let aes256ctr: CIPHER
    public static let aes256ccm: CIPHER
    public static let aes256gcm: CIPHER
    public static let aes256xts: CIPHER
    public static let aes256wrap: CIPHER
    public static let aes256wrapPad: CIPHER
    public static let aes256CbcHmacSha1: CIPHER
    public static let aes256CbcHmacSha256: CIPHER


    /*
     * 加密
     *
     * 参数 cipher - AES算法类型（见 AES 的静态成员变量）
     * 参数 input - 加密数据
     * 参数 key - 密钥 密钥可选 16、24、32 字节
     * 参数 iv - 偏移量
     *          一般为 16 字节，使用 ecb 方式，设置 iv 无效 
     *          默认 16 位 0
     * 参数 padding - 填充方式
     *          默认 EVP_PADDING_PKCS7，建议选择安全填充方式
     * 返回值 Array<UInt8> - 加密后的数据
     */    
    public static func encrypt(cipher: CIPHER, 
                        input: Array<UInt8>,
                        key: Array<UInt8>, 
                        iv!: Array<UInt8> = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
                        padding!: Int32 = EVP_PADDING_PKCS7): Array<UInt8>

    /*
     * 加密
     *
    * 参数 cipher - AES算法类型（见 AES 的静态成员变量）
     * 参数 input - 加密数据
     * 参数 key - 密钥 密钥可选 16、24、32 字节
     * 参数 iv - 偏移量
     *          一般为 16 字节，使用 ecb 方式，设置 iv 无效 
     *          默认 16 位 0
     * 参数 padding - 填充方式
     *          默认 EVP_PADDING_PKCS7，建议选择安全填充方式
     * 返回值 Array<UInt8> - 解密后的数据
     */
    public static func decrypt(cipher: CIPHER, 
                        input: Array<UInt8>, 
                        key: Array<UInt8>, 
                        iv!: Array<UInt8> = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
                        padding!: Int32 = EVP_PADDING_PKCS7): Array<UInt8>
   
}
```

##### 2.4.2 示例

######  2.4.2.1 AES.aes128Ecb 示例

代码如下

```
from crypto4cj import symmetrycj.*
from std import unittest.*
from std import unittest.testmacro.*

main() {   
    let testAes = TestAes()
    testAes.aesEcb() 
    return 0
}

@Test
public class TestAes {
    @TestCase
    public func aesEcb(): Unit {
        let input: Array<UInt8> = [115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97,1]   
        let encryptData: Array<UInt8> = encrypt(AES.aes128Ecb, input)
        let decryptData: Array<UInt8> = decrypt(AES.aes128Ecb,encryptData)  
        println("原数据： ${encryptData}")
        println("加密后数据： ${encryptData}")
        println("解密后数据： ${decryptData}")
        @Assert(decryptData, input)
    }

}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "1234567812345678".toArray()
    return  AES.encrypt(c, input, key)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
   let key: Array<UInt8> = "1234567812345678".toArray()
    return  AES.decrypt(c, input, key)   
}
```
运行结果如下：

```
原数据： [125, 164, 224, 105, 72, 193, 144, 236, 246, 51, 98, 85, 23, 193, 231, 203, 125, 164, 224, 105, 72, 193, 144, 236, 246, 51, 98, 85, 23, 193, 231, 203, 192, 157, 156, 113, 52, 139, 9, 147, 95, 9, 237, 186, 249, 102, 149, 212]
加密后数据： [125, 164, 224, 105, 72, 193, 144, 236, 246, 51, 98, 85, 23, 193, 231, 203, 125, 164, 224, 105, 72, 193, 144, 236, 246, 51, 98, 85, 23, 193, 231, 203, 192, 157, 156, 113, 52, 139, 9, 147, 95, 9, 237, 186, 249, 102, 149, 212]
解密后数据： [115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 1]
```

######  2.4.2.2 AES.aes128Cbc 示例

```
from crypto4cj import symmetrycj.*
from std import unittest.*
from std import unittest.testmacro.*

main() {   
    let testAes = TestAes()
    testAes.aesTest() 
    return 0
}

@Test
public class TestAes {
    @TestCase
    public func aesTest(): Unit {
        let input: Array<UInt8> = [115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97,1]   
        let encryptData: Array<UInt8> = encrypt(AES.aes128Cbc, input)
        let decryptData: Array<UInt8> = decrypt(AES.aes128Cbc,encryptData)  
        println("原数据： ${encryptData}")
        println("加密后数据： ${encryptData}")
        println("解密后数据： ${decryptData}")
        @Assert(decryptData, input)
    }

}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "1234567812345678".toArray()
    let iv: Array<UInt8> = "0000000000000000".toArray()
    return  AES.encrypt(c, input, key,iv:iv)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
   let key: Array<UInt8> = "1234567812345678".toArray()
    let iv: Array<UInt8> = "0000000000000000".toArray()
    return  AES.decrypt(c, input, key,iv:iv)   
}
```

```
原数据： [62, 115, 132, 69, 108, 28, 212, 50, 212, 154, 6, 21, 196, 170, 59, 57, 76, 99, 170, 63, 102, 173, 232, 183, 17, 83, 37, 119, 47, 85, 119, 77, 175, 0, 161, 242, 170, 228, 55, 22, 5, 153, 100, 63, 65, 4, 252, 88]
加密后数据： [62, 115, 132, 69, 108, 28, 212, 50, 212, 154, 6, 21, 196, 170, 59, 57, 76, 99, 170, 63, 102, 173, 232, 183, 17, 83, 37, 119, 47, 85, 119, 77, 175, 0, 161, 242, 170, 228, 55, 22, 5, 153, 100, 63, 65, 4, 252, 88]
解密后数据： [115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 1]
```

######  2.4.2.3 AES.aes128Cfb1 示例

```
from crypto4cj import symmetrycj.*
from std import unittest.*
from std import unittest.testmacro.*

main() {   
    let testAes = TestAes()
    testAes.aesTest() 
    return 0
}

@Test
public class TestAes {
    @TestCase
    public func aesTest(): Unit {
        let input: Array<UInt8> = [115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97,1]   
        let encryptData: Array<UInt8> = encrypt(AES.aes128Cfb1, input)
        let decryptData: Array<UInt8> = decrypt(AES.aes128Cfb1,encryptData)  
        println("原数据： ${encryptData}")
        println("加密后数据： ${encryptData}")
        println("解密后数据： ${decryptData}")
        @Assert(decryptData, input)
    }

}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "1234567812345678".toArray()
    let iv: Array<UInt8> = "0000000000000000".toArray()
    return  AES.encrypt(c, input, key,iv:iv)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
   let key: Array<UInt8> = "1234567812345678".toArray()
    let iv: Array<UInt8> = "0000000000000000".toArray()
    return  AES.decrypt(c, input, key,iv:iv)   
}
```

```
原数据： [213, 142, 96, 50, 137, 25, 218, 23, 46, 109, 227, 187, 96, 213, 212, 218, 81, 179, 130, 162, 169, 57, 74, 252, 125, 20, 230, 106, 223, 144, 179, 169, 7]
加密后数据： [213, 142, 96, 50, 137, 25, 218, 23, 46, 109, 227, 187, 96, 213, 212, 218, 81, 179, 130, 162, 169, 57, 74, 252, 125, 20, 230, 106, 223, 144, 179, 169, 7]
解密后数据： [115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 115, 107, 102, 104, 97, 102, 97, 104, 103, 108, 107, 97, 104, 103, 108, 97, 1]
```

## 3 提供大数相关功能，用于非对称加密算法

前置条件：NA 

场景：
1. 可支持大数基本的运算。

约束：主要用于非对称算法

性能： 支持版本几何性能持平

可靠性： NA

### 3.1 BIGNUM

大数一般指的是位数很多的数。计算机表示的数的大小是有限的，精度也是有限的，它不能支持大数运算。密码学中采用了很多大数计算，主要用于非对称算法。

支持大数初始化函数、计算类函数、随机函数、与字符/位相关的函数、上下文结构的功能

#### 3.1.1 全局函数

##### 初始化函数

```
/*
 * 创建一个空的大数对象。
 *
 * 返回值 CPointer<BIGNUM>
 */
public func bnNew(): CPointer<BIGNUM>

/*
 * 将 a 中所有项均赋值为 0，但是内存并没有释放。
 *
 * 参数 a 
 * 返回值 Unit
 */
public func bnClear(a: CPointer<BIGNUM>): Unit

/*
 * 释放大数对象，每个创建的大数对象都需要释放。
 * 不能对同一个大数进行连续内存释放操作
 * 
 * 参数 a - 大数对象
 * 返回值 Unit
 */
public func bnFree(a: CPointer<BIGNUM>): Unit

/*
 * 相当与将 bnFree 和 bnClear 综合，要不就赋值 0，要不就释放空间。
 * 不能对同一个大数进行连续内存释放操作
 * 
 * 参数 a - 大数
 *
 * 返回值 Unit
 */
public func bnClearFree(a: CPointer<BIGNUM>): Unit
```

##### 计算类函数

```
/*
 * 将整数设置给大数对象。
 * 
 * 参数 a - 大数对象
 * 参数 w - 整数
 * 返回值 Unit
 */
public func bnSetWord(a: CPointer<BIGNUM>, w: UInt64): Unit

/*
 * 从大数中提取整数。
 * 
 * 参数 a - 大数
 * 返回值 UInt64 - 结果
 */
public func bnGetWord(a: CPointer<BIGNUM>): UInt64

/*
 * 比较两个大数
 * 
 * 参数 a - 大数
 * 参数 b - 大数
 * 返回值 Int32 -  a < b return -1 
 *                a == b return 0 
 *                a > b return 1
 */
public func bnCmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32

/*
 * 从大数提取 10 进制字符串。
 * 
 * 参数 a - 大数
 * 返回值 String
 */
public func bnBn2dec(a: CPointer<BIGNUM>): String

/*
 * 将 b 复制给 a ,正确返回值 a。
 * 
 * 参数 a - 大数
 * 参数 b - 大数
 * 返回值 CPointer<BIGNUM> - success a , error null
 */
public func bnCopy(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): CPointer<BIGNUM>

/*
 * 新建一个 BIGNUM 结构，将 a 复制给新建结构返回。
 * 
 * 参数 a - 大数
 * 返回值 CPointer<BIGNUM>
 */
public func bnDup(a: CPointer<BIGNUM>): CPointer<BIGNUM>

/*
 * 交换 a,b。
 * 
 * 参数 a - 大数
 * 参数 b - 大数
 * 返回值 Unit
 */
public func bnSwap(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit

/*
 * 返回值 a 占用的比特数。
 * 
 * 参数 a - 大数
 * 返回值 Int32
 */
public func bnNumBits(a: CPointer<BIGNUM>): Int32

/*
 * 他返回有意义比特的位数，例如 0x00000111 为 9。
 * 
 * 参数 a
 * 返回值 Int32
 */
public func bnNumBitsWord(a: UInt64): Int32

/*
 * 返回一个为 1 的大数。
 *
 * 返回值 CPointer<BIGNUM>
 */
public func bnValueOne(): CPointer<BIGNUM>

/*
 * 判断 a 与 b 的绝对值是否相等。
 * 
 * 参数 a - 大数
 * 参数 b - 大数
 * 返回值 Int32 - |a| < |b| return -1 
 *                 |a| == |b| return 0 
 *                 |a| > |b| return 1
 */
public func bnUcmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32

/*
 * 判断 a 是不是为 0。
 * 
 * 参数 a - 大数
 * 返回值 Bool
 */
public func bnIsZero(a: CPointer<BIGNUM>): Bool

/*
 * 判断 a 是不是 1。
 * 
 * 参数 a - 大数
 * 返回值 Bool
 */
public func bnIsOne(a: CPointer<BIGNUM>): Bool

/*
 * 判断 a 是不是值 w。
 * 
 * 参数 a - 大数
 * 参数 w
 * 返回值 Bool
 */
public func bnIsWord(a: CPointer<BIGNUM>, w: UInt64): Bool

/*
 * 对大数执行整数加法操作。
 * 
 * 参数 r  - 和
 * 参数 a - 加数
 * 参数 b - 加数
 * 返回值 Unit
 */
public func bnAdd(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit

/*
 * 判断a是不是一个奇数
 * 
 * 参数 a - large numbers
 * 返回值 Bool
 */
public func bnIsOdd(a: CPointer<BIGNUM>): Bool

/*
 * 计算a与b的差，值储存在r中, r = a - b
 * 
 * 参数 r  - difference
 * 参数 a - large numbers
 * 参数 b - large numbers
 * 返回值 Unit
 */
public func bnSub(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit

/*
 * 大数 a 加上 w，值储存在 a 中，a = a + w
 * 
 * 参数 a - large numbers
 * 参数 w       
 * 返回值 Unit 
 */
public func bnAddWord(a: CPointer<BIGNUM>, w: UInt64): Unit

/*
 * 大数 a 减去 w，值储存在 a 中，a = a - w
 * 
 * 参数 a - large numbers
 * 参数 w          
 * 返回值 Unit
 */
public func bnSubWord(a: CPointer<BIGNUM>, w: UInt64): Unit

/*
 * 大数 a 乘以 w，值储存在 a 中，a = a * w 
 * 
 * 参数 a: CPointer<BIGNUM> - large numbers
 * 参数 w: UInt64          
 * 返回值 Unit
 */
public func bnMulWord(a: CPointer<BIGNUM>, w: UInt64): Unit

/*
 * 大数 a 除以 w，值储存在 a 中，返回余数 a = a / w
 * 
 * 参数 a - large numbers
 * 参数 w
 * 返回值 Unit
 */
public func bnDivWord(a: CPointer<BIGNUM>, w: UInt64): Unit

/*
 * 大数 a 模 w，返回余数 a = a % w 
 * 
 * 参数 a - large numbers
 * 参数 w          
 * 返回值 Unit
 */
public func bnModWord(a: CPointer<BIGNUM>, w: UInt64): UInt64

/*
 * 计算a与b的积，值储存在r中 r = a * b;
 * 
 * 参数 r  - product
 * 参数 a - bignum
 * 参数 b - bignum
 * 参数 ctx - BN_CTX
 * 返回值 Unit
 */
public func bnMul(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit

/*
 * 计算a的平方，值储存在r中,r = a * a;
 * 
 * 参数 r  - square
 * 参数 a - bignum
 * 参数 ctx - BN_CTX
 * 返回值 Unit
 */
public func bnSqr(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit

/*
 * 计算m与d的商，值储存在dv中，余数储存在rem中, dv = m / d , rem = m % d
 * 
 * 参数 dv - merchant
 * 参数 rem - remainder
 * 参数 m - bignum
 * 参数 d - bignum
 * 参数 ctx - BN_CTX
 * 返回值 Unit
 */
public func bnDiv(dv: CPointer<BIGNUM>, rem: CPointer<BIGNUM>, m: CPointer<BIGNUM>, d: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit

/*
 * 计算a与m的模，并且结果如果小于0，就加上m，值储存在r中, r = ( (a % m) + m) % m
 * 
 * 参数 r  - value
 * 参数 a - bignum
 * 参数 m - bignum
 * 参数 ctx - BN_CTX
 * 返回值 Unit
 */
public func bnNnmod(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit

/*
 * 计算a与b的和，再模m，值储存在r中, r = (a + b) % m
 * 
 * 参数 r  - value
 * 参数 a  - bignum
 * 参数 b - bignum
 * 参数 m - bignum
 * 参数 ctx - BN_CTX
 * 返回值 Unit
 */
public func bnModAdd(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit

/*
 * 计算a与b的差，再模m，值储存在r中, r = (a - b) % m
 * 
 * 参数 r - value
 * 参数 a - bignum
 * 参数 b - bignum
 * 参数 m - bignum
 * 参数 ctx - BN_CTX
 * 返回值 Unit
 */
public func bnModSub(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit

/*
 * 计算a与b的积，再模m，值储存在r中,  r =(a * b) % m
 * 
 * 参数 r - value
 * 参数 a - bignum
 * 参数 b - bignum
 * 参数 m - bignum
 * 参数 ctx - BN_CTX
 * 返回值 Unit
 */
public func bnModMul(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit

/*
 * 计算a的平方，再模m，值储存在r中, r = (a * a) % m
 * 
 * 参数 r - value
 * 参数 a - bignum
 * 参数 m - bignum
 * 参数 ctx - BN_CTX
 * 返回值 Unit
 */
public func bnModSqr(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit

/*
 * 计算a的p次方，值储存在r中, r = a^p
 * 
 * 参数 r - value
 * 参数 a - bignum
 * 参数 p - bignum
 * 参数 ctx - BN_CTX
 * 返回值 Unit
 */
public func bnExp(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, p: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit

/*
 * 计算a的p次方，再模m，值储存在r中, r = (a ^ p) % m
 * 
 * 参数 r - value
 * 参数 a - bignum
 * 参数 p - bignum
 * 参数 m - bignum
 * 参数 ctx - BN_CTX
 * 返回值 Unit
 */
public func bnModExp(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, p: CPointer<BIGNUM>, m: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit

/*
 * 计算a与b的最大公约数，值储存在r中, r = gcd(a,b)
 * 
 * 参数 r - value
 * 参数 a - bignum
 * 参数 b - bignum
 * 参数 ctx - BN_CTX
 * 返回值 Unit
 */
public func bnGcd(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>, ctx: CPointer<BN_CTX>): Unit

```

##### 随机函数

```
/*
 * 生成指定位的强随机大数。
 * 
 * 参数 rnd - 随机大数
 * 参数 bits - 指定位数 ( > 0 )
 * 参数 top - 头部
 *      BN_RAND_TOP_ANY = -1  最高位为0 
 *      BN_RAND_TOP_ONE  = 0  最高位为1 
 *      BN_RAND_TOP_TWO  = 1  最高位和次高位为1
 * 参数 bottom - 尾部
 *      BN_RAND_BOTTOM_ANY = 0 尾部位随机
 *      BN_RAND_BOTTOM_ODD  = 1 尾部位置1，表示奇数
 * 返回值 Unit
 */
public func bnRand(rnd: CPointer<BIGNUM>, bits: Int32, top: Int32, bottom: Int32): Unit

/*
 * 生成0 ~ range范围的大数
 * 
 * 参数 rnd - 生成的随机大数
 * 参数 range - 范围( 0 ~ range)
 * 返回值 Unit
 */
public func bnRandRange(rnd: CPointer<BIGNUM>, range: CPointer<BIGNUM>): Unit

/*
 * 产生一个伪随机数。
 * 
 * 参数 rnd - 随机大数
 * 参数 bits - 指定位数 ( > 0 )
 * 参数 top - 头部
 *      BN_RAND_TOP_ANY = -1  最高位为0 
 *      BN_RAND_TOP_ONE  = 0  最高位为1 
 *      BN_RAND_TOP_TWO  = 1  最高位和次高位为1
 * 参数 bottom - 尾部
 *      BN_RAND_BOTTOM_ANY = 0 尾部位随机
 *      BN_RAND_BOTTOM_ODD  = 1 尾部位置1，表示奇数
 * 返回值 Unit
 */
public func bnPseudoRand(rnd: CPointer<BIGNUM>, bits: Int32, top: Int32, bottom: Int32): Unit

/*
 * 生成0 ~ range范围的大数
 * 
 * 参数 rnd - 生成的随机大数
 * 参数 range - 范围( 0 ~ range)
 * 返回值 Unit
 */
public func bnPseudoRandRange(rnd: CPointer<BIGNUM>, range: CPointer<BIGNUM>): Unit
```

##### 与 字符/位 相关的函数

```
/*
 * 将 |a| 转化为 ASCLL 返回,并返回它的长度
 * 
 * 参数 a - large number
 * 返回值 String - ASCLL
 * 返回值 Int32 - length
 */
public func bnBn2bin(a: CPointer<BIGNUM>): (String, Int32)

/*
 * 将 s 中前 len 位的正整数转化为大数存在 ret
 * 
 * 参数 s
 * 参数 len
 * 参数 ret
 * 返回值 Unit
 */
public func bnBin2bin(s: String, len: Int32, ret: CPointer<BIGNUM>): Unit

/*
 * 将大数转化为十六进制的字符串返回
 * 
 * 参数 a
 * 返回值 String
 */
public func bnBn2hex(a: CPointer<BIGNUM>): String

/*
 * 将十六进制字符串转换为大数
 * 
 * 参数 a
 * 参数 str
 * 返回值 Unit
 */
public func bnHex2bn(a: CPointer<BIGNUM>, str: String): Unit

/*
 * 将十进制字符串转换为大数
 * 
 * 参数 a
 * 参数 str
 * 返回值 Unit
 */
public func bnDec2bn(a: CPointer<BIGNUM>, str: String): Unit

/*
 * 将a中的第n位设置为1，假如a小于n位将扩展
 * 
 * 参数 a
 * 参数 n
 * 返回值 Unit
 */
public func bnSetBit(a: CPointer<BIGNUM>, n: Int32): Unit

/*
 * 将 a 中的第 n 为设置为 0，假如 a 小于 n 位，a 保持不变
 * 
 * 参数 a
 * 参数 n
 * 返回值 Unit
 */
public func bnClearBit(a: CPointer<BIGNUM>, n: Int32): Unit

/*
 * 测试a中的第n位是否已经设置
 * 
 * 参数 a
 * 参数 n
 * 返回值 Bool - true: 设置
 *             false: 未设置
 */
public func bnIsBit(a: CPointer<BIGNUM>, n: Int32): Bool

/*
 * 将a截断至n位，假如a小于n位将出错
 * 
 * 参数 a
 * 参数 n
 * 返回值 Unit
 */
public func bnMaskBit(a: CPointer<BIGNUM>, n: Int32): Unit

/*
 * a左移1位，结果存于r
 * 
 * 参数 r
 * 参数 a
 * 返回值 Unit
 */
public func bnLshift1(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>): Unit

/*
 * a右移1位，结果存于r
 * 
 * 参数 r
 * 参数 a
 * 返回值 Unit
 */
public func bnRshift1(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>): Unit

/*
 * a左移n位，结果存于r
 * 
 * 参数 r
 * 参数 a: CPointer<BIGNUM>
 * 返回值 Unit
 */
public func bnLshift(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, n: Int32): Unit

/*
 * a右移n位，结果存于r
 * 
 * 参数 r
 * 参数 a
 * 返回值 Unit
 */
public func bnRshift(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, n: Int32): Unit
```
##### 上下文结构

```
/*
 * 申请一个新的上下文结构
 *
 * 返回值 CPointer<BN_CTX>
 */
public func bnCtxNew(): CPointer<BN_CTX>

/*
 * 释放上下文结构
 * 
 * 参数 c - CPointer<BN_CTX>
 *
 * 返回值 Unit
 */
public func bnCtxFree(c: CPointer<BN_CTX>): Unit
```

#### 3.1.2 其他接口

与 c 互操作的结构体，使用方式为 CPointer&lt;BN_CTX&gt; CPointer&lt;BIGNUM&gt;

```
public struct BIGNUM
public struct BN_CTX
```

#### 3.1.3 示例

```
from crypto4cj import bignumcj.*
from std import collection.*

main() {    
    var pBNa: CPointer<BIGNUM> = bnNew()
    var pBNb: CPointer<BIGNUM> = bnNew()
    var pBNr: CPointer<BIGNUM> = bnNew()
    bnSetWord(pBNa, 1)
    bnSetWord(pBNb, 2)
    bnAdd(pBNr, pBNa, pBNb)
    var res = bnGetWord(pBNr)
    var ret = bnBn2dec(pBNr)
    bnFree(pBNa)
    bnFree(pBNb)
    bnFree(pBNr)
    if(res != 3) {
        return -1
    }
    return 0
}
```
运行结果如下：

```cangjie
0
```

## 4 提供 DSA、DH 非对称加密算法

前置条件：NA 

场景：
1. 支持非对称加密算法。

性能： 支持版本几何性能持平

可靠性： NA

### 4.1 DSA

DSA使用公开密钥，为接受者验证数据的完整性，也可用于由第三方去确定签名和所签数据的真实性。

支持 dsa 签名验证

#### 4.1.1 主要接口

##### enum DsaTypeId

DSA 签名验证类型

```cangjie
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
##### class DSASIG

签名结构

```
public class DSASIG {

    /*
     * 初始化 DSASIG
     */
    public init()

    /*
     * 初始化 DSASIG
     * 
     * 参数 r - DSASIG 值
     */
    public init(r: UInt64)

    /*
     * 获取 DSASIG 值
     *
     * 返回值 UInt64 
     */
    public func getDsaSign(): UInt64
}
```

##### class DSA

DSA 数据结构

```
public class DSA {

    /*
     * 初始化 DSA
     */
    public init()
}
```

##### class SINCALLOC

给签名值分配地址

```
public class SINCALLOC {

    /*
     * 初始化 SINCALLOC
     */
    public init(dsa: DSA)
}
```

##### class SINSTR

签名后的值

```
public class SINSTR {

    /*
     * 初始化 SINSTR
     */
    public init(s: Array<UInt8>, l: Int32)
    /*
     * 获取签名后值得长度
     *
     * 返回值 Int32
     */
    public func getSinLen(): Int32
    /*
     * 获取签名后值
     *
     * 返回值 Array<UInt8>
     */
    public func getArrayUtf8(): Array<UInt8>

}
```

#### 4.1.2 全局函数

```cangjie
/*
 * 生成一个DSA数据结构
 *
 * 返回值 DSA
 */
public func dsaNew(): DSA

/*
 * 生成密钥参数。
 * 
 * 参数 dsa - DSA
 * 参数 bits - bits 位于 512 到 1024 之间，且为 64 的倍数
 * 返回值 Unit
 */
public func dsaGenerateParameters(dsa: DSA, bits: Int32): Unit

/*
 * 根据密钥参数生成公私钥
 * 
 * 参数 dsa - DSA
 * 返回值 Unit
 */
public func dsaGenerateKey(dsa: DSA): Unit

/*
 * DSA 签名
 * 
 * 参数 types - dsa 签名类型
 * 参数 dgst - 签名数据
 * 参数 sig - 签名值缓存区
 * 参数 dsa - DSA
 * 返回值 SINSTR - 签名后的值
 */
public func dsaSign(types: DsaTypeId, dgst: Array<UInt8>, sig: SINCALLOC, dsa: DSA): SINSTR

/*
 * DSA 验证
 * 
 * 参数 types - dsa验证类型，同签名类型一致
 * 参数 dgst - 签名数据
 * 参数 sigbuf - 签名后值（dsaSign 返回值）
 * 参数 dsa - DSA
 * 返回值 Int32 - 1 验证成功
 *             -  其他失败
 */
public func dsaVerify(types: DsaTypeId, dgst: Array<UInt8>, sigbuf: SINSTR, dsa: DSA): Int32

/*
 * 获取DSA密钥长度的字节数
 * 
 * 参数 dsa - DSA
 * 返回值 Int32
 */
public func dsaSize(dsa: DSA): Int32

/*
 * 将 DSA 密钥及相关参数输出
 * 
 * 参数 dsa - DSA
 * 返回值 Int32 - 成功 1，失败 0
 */
public func dsaPrint(dsa: DSA): Int32

/*
 * 生成 DSA 公钥 pem 文件
 * 
 * 参数 pub_key_fn - 文件路径
 * 参数 dsa - DSA
 * 返回值 Unit
 */
public func pemWriteDsaPub(pub_key_fn: String, dsa: DSA): Unit

/*
 * 生成 DSA 私钥 pem 文件
 * 
 * 参数 pub_key_fn - 文件路径
 * 参数 dsa - DSA
 * 返回值 Unit
 */
public func pemWriteDsaPri(pub_key_fn: String, dsa: DSA): Unit

/*
 * 生成 DSA 密钥参数 pem 文件
 * 
 * 参数 pub_key_fn - 文件路径
 * 参数 dsa - DSA
 * 返回值 Unit
 */
public func pemWriteDsaPara(pub_key_fn: String, dsa: DSA): Unit

/*
 * 从私钥文件读取 DSA 私钥
 * 
 * 参数 pri_key_fn - 文件路径
 * 返回值 DSA
 */
public func pemReadDsaPri(pri_key_fn: String): DSA

/*
 * 从公钥文件读取 DSA 公钥
 * 
 * 参数 pub_key_fn - 文件路径
 * 返回值 DSA
 */
public func pemReadDsaPub(pub_key_fn: String): DSA

/*
 * DSA 数字签名
 * 
 * 参数 dgst - 签名数据
 * 参数 pri_key_fn - 文件路径
 * 返回值 DSA
 */
public func dsaDoSign(dgst: Array<UInt8>, pri_key_fn: String): DSASIG

/*
 * DSA 数字签名验证
 * 
 * 参数 dgst - 签名数据
 * 参数 sig - 签名结构（取自 dsaDoSign 返回值）
 * 参数 pub_key_fn - 文件路径
 * 返回值 DSA - 1 验证成功，其他失败
 */
public func dsaDoVerify(dgst: Array<UInt8>, sig: DSASIG, pub_key_fn: String): Int32
```

#### 4.1.3 示例

代码如下：

```
from crypto4cj import dsacj.*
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
运行结果如下：

```
0
```

### 4.2 DH

DH算法是W.Diffie和M.Hellman提出的。此算法是最早的公钥算法。它实质是一个通信双方进行密钥协商的协议：两个实体中的任何一个使用自己的私钥和另一实体的公钥，得到一个对称密钥，这一对称密钥其它实体都计算不出来。DH算法的安全性基于有限域上计算离散对数的困难性。离散对数的研究现状表明：所使用的DH密钥至少需要1024位，才能保证有足够的中、长期安全。

支持 dh 共享密钥生成功能

#### 4.2.1 主要接口

##### enum DHGENERATOR

密钥参数生成安全素数的生成器，通常选择 2 或 5.

```cangjie
public enum DHGENERATOR <: ToString{ 
    | DH_GENERATOR_2		
    | DH_GENERATOR_3		
    | DH_GENERATOR_5		

    /*
     * 获取生成器的值
     * 返回值 Int32 
     */
    public func getNum(): Int32
}
```
##### class SHAREMALLOC

给共享密钥分配内存

```
public class SHAREMALLOC {
    /*
     * 初始化 SHAREMALLOC
     */
    public init(dh: DH)

    /*
     * 获得共享密钥内存
     *
     * 返回值 UInt64 
     */
    public func getShareMalloc(): CString

}
```
##### class DH

DH 结构

```
public class DH {

    /*
     * 初始化
     */
    public init()
}
```

#### 4.2.2 全局函数

```
/*
 * 生成 DH 数据结构
 *
 * 返回值 DH 
 */
public func dhNew(): DH

/*
 * 获取 DH 密钥长度的字节数。
 *
 * 参数 dh 
 * 返回值 Int32 - 字节数
 */
public func dhSize(dh: DH): Int32 

/*
 * 生成 DH 密钥参数。
 * 生成的密钥长度为 安全素数长度/8, 小数部分直接进位，如 513 计算的密钥长度为 65
 *
 * 参数 dh 
 * 参数 prime_len - 生成的安全素数的长度,512-10000 间的任意整数
 * 参数 generator - 生成器
 * 返回值 Unit
 */
public func dhGenerateParameters(dh: DH, prime_len: Int32, generator: DHGENERATOR): Unit 

/*
 * 检查 DH 密钥。
 *
 * 参数 dh
 * 返回值 Unit
 */
public func dhCheck(dh: DH): Unit

/*
 * 生成 DH 公私钥。
 *
 * 参数 dh
 * 返回值 Unit
 */
public func dhGenerateKey(dh: DH): Unit

/*
 * 检查公钥。
 *
 * 参数 dh
 * 参数 pub_key
 * 返回值 Unit
 */
public func dhCheckPubKey(dh: DH, pub_key: CPointer<BIGNUM>): Unit 

/*
 * 计算共享密钥，用于数据交换。去除前导零字节。
 *
 * 参数 key - SHAREMALLOC 类型
 * 参数 pub_key - 共享公钥
 * 参数 dh
 * 返回值 Int32 - 生成共享密钥长度，可用于测试生成共享密钥是否成功
 * 返回值 Array<UInt8> - 生成的共享密钥，可用于测试生成共享密钥是否成功
 */
public func dhComputeKey(key: SHAREMALLOC, pub_key: CPointer<BIGNUM>, dh: DH): (Int32, Array<UInt8>)

/*
 * 计算共享密钥，用于数据交换。保留前导零字节。
 *
 * 参数 key - SHAREMALLOC 类型
 * 参数 pub_key - 共享公钥
 * 参数 dh
 * 返回值 Int32 - 生成共享密钥长度，可用于测试生成共享密钥是否成功
 * 返回值 Array<UInt8> - 生成的共享密钥，可用于测试生成共享密钥是否成功
 */
public func dhComputePaddeKey(key: SHAREMALLOC, pub_key: CPointer<BIGNUM>, dh: UInt64): (Int32, Array<UInt8>)

/*
 * 打印 DH 密钥参数。
 *
 * 参数 dh
 * 返回值 Unit
 */
public func dhParamsPrint(x: DH): Unit

/*
 * 获取 DH 密钥参数素数。
 *
 * 参数 dh
 * 返回值 CPointer<BIGNUM>
 */
public func dhGetP(dh: DH): CPointer<BIGNUM>

/*
 * 获取 DH 密钥参数素数。
 *
 * 参数 dh
 * 返回值 CPointer<BIGNUM>
 */
public func dhGetQ(dh: DH): CPointer<BIGNUM>

/*
 * 获取 DH 密钥参数生成器。
 *
 * 参数 dh
 * 返回值 CPointer<BIGNUM>
 */
public func dhGetG(dh: DH): CPointer<BIGNUM>

/*
 * 获取 DH 私钥。
 *
 * 参数 dh
 * 返回值 CPointer<BIGNUM>
 */
public func dhGetPrivKey(dh: DH): CPointer<BIGNUM>

/*
 * 获取 DH 公钥。
 *
 * 参数 dh
 * 返回值 CPointer<BIGNUM>
 */
public func dhGetPubKey(dh: DH): CPointer<BIGNUM>

/*
 * 设置 DH 密钥参数。
 *
 * 参数 dh
 * 参数 p - 密钥参数素数
 * 参数 q - 密钥参数素数
 * 参数 g - 密钥参数生成器
 * 返回值 CPointer<BIGNUM>
 */
public func dnSetPQG(dh: DH, p: CPointer<BIGNUM>, q: CPointer<BIGNUM>, g: CPointer<BIGNUM>): Unit

/*
 * 设置 DH 公私钥。
 *
 * 参数 dh
 * 参数 pubKey - 公钥
 * 参数 privKey - 私钥
 * 返回值 CPointer<BIGNUM>
 */
public func dhSetKey(dh: DH, pubKey: CPointer<BIGNUM>, privKey: CPointer<BIGNUM>): Unit

/*
 * 将密钥参数输出到 pem 文件。
 *
 * 参数 params_fn - 文件路径
 * 参数 x - dh
 * 返回值 CPointer<BIGNUM>
 */
public func pemWriteDHparams(params_fn: String, x: DH): Unit 

/*
 * 从文件读取密钥参数。
 *
 * 参数 params_fn - 文件路径
 * 返回值 DH
 */
public func pemReadDHparams(params_fn: String): DH 
```

#### 4.2.3 示例

代码如下：

```cangjie
from crypto4cj import dhcj.*
from crypto4cj import bignumcj.*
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
    dhParamsPrint(d1)

    var (len3, sharekey33) = dhComputePaddeKey(sharekey1, d2Pub, d1)
    var (len4, sharekey44) = dhComputePaddeKey(sharekey2, d1Pub, d2)

    if(len1 != len2 || sharekey11 != sharekey22) {
       return -1
    }
    return 0 
}
```

运行结果如下：

```cangjie
0
```


## 5 提供 DES、SM4 对称加密算法

### 5.1 DES

#### 5.1.1 主要接口

##### class DES

加密和解密密钥 key 和偏移量 iv不能使用同一个变量。

填充方式 padding 可选值如下：

```
public let EVP_PADDING_NO: Int32 = 0        // 如果加密的数据是 8(DES 加密数据块长) 的倍数，用此 padding 比较准确
public let EVP_PADDING_PKCS7: Int32 = 1     // 安全填充方式
public let EVP_PADDING_ISO7816_4: Int32 = 2 // 安全填充方式
public let EVP_PADDING_ANSI923: Int32 = 3
public let EVP_PADDING_ISO10126: Int32 = 4
public let EVP_PADDING_ZERO: Int32 = 5
```

```
public class DES {
    // DES
    public static let desEcb: CIPHER
    public static let desCbc: CIPHER
    public static let desCfb64: CIPHER
    public static let desCfb1: CIPHER
    public static let desCfb8: CIPHER
    public static let desOfb: CIPHER

    // DES 两重数据加密算法
    public static let desEde: CIPHER
    public static let desEdeEcb: CIPHER
    public static let desEdeCfb64: CIPHER
    public static let desEdeOfb: CIPHER
    public static let desEdeCbc: CIPHER

    // DES 三重数据加密算法
    public static let desEde3: CIPHER
    public static let desEde3Ecb: CIPHER
    public static let desEde3Cfb64: CIPHER
    public static let desEde3Cfb1: CIPHER
    public static let desEde3Cfb8: CIPHER
    public static let desEde3Ofb: CIPHER
    public static let desEde3Cbc: CIPHER

    // DESX
    public static let desxCbc: CIPHER

    /*
     * 加密
     *
     * 参数 cipher - DES算法类型（见 DES 的静态成员变量）
     * 参数 input - 加密数据
     * 参数 key - 密钥
     *            DES - 密钥为 8 字节
     *            2DES - 密钥为 16 字节
     *            3DES - 密钥为 24 字节
     * 参数 iv - 偏移量
     *          一般为 8 字节，使用 ecb 方式，设置 iv 无效 
     * 参数 padding - 填充方式
     *          默认 EVP_PADDING_PKCS7，建议选择安全填充方式
     * 返回值 Array<UInt8> - 加密后的数据
     */    
    public static func encrypt(cipher: CIPHER, 
                        input: Array<UInt8>,
                        key: Array<UInt8>, 
                        iv: Array<UInt8>,
                        padding!: Int32 = EVP_PADDING_PKCS7): Array<UInt8>

    /*
     * 加密
     *
     * 参数 cipher - DES算法类型（见 DES 的静态成员变量）
     * 参数 input - 解密数据
     * 参数 key - 密钥
     *            DES - 密钥为 8 字节
     *            2DES - 密钥为 16 字节
     *            3DES - 密钥为 24 字节
     * 参数 iv - 偏移量
     *          一般为 8 字节，使用 ecb 方式，设置 iv 无效 
     * 参数 padding - 填充方式
     *          默认 EVP_PADDING_PKCS7，建议选择安全填充方式
     * 返回值 Array<UInt8> - 解密后的数据
     */
    public static func decrypt(cipher: CIPHER, 
                        input: Array<UInt8>, 
                        key: Array<UInt8>, 
                        iv: Array<UInt8>,
                        padding!: Int32 = EVP_PADDING_PKCS7): Array<UInt8>
   
}
```

#### 5.1.2 示例

代码如下

```
from crypto4cj import symmetrycj.*
from encoding import hex.*

main() {   
    desEcb() 
    desCbc()
    return 0
}

public func desEcb(): Unit {
    let input: Array<UInt8> = "hellowolrtyhjhyu".toArray()    
    let encryptData: Array<UInt8> = encrypt(DES.desEcb, input)
    let decryptData: Array<UInt8> = decrypt(DES.desEcb,encryptData) 
    println("原数据: ${input.toString()}") 
    println("加密后数据: ${encryptData.toString()}") 
    println("解密后数据: ${decryptData.toString()}") 
    println("加密后数据 hex:${toHexString(encryptData)}")
}

public func desCbc(): Unit {
    let input: Array<UInt8> = "hellowolrtyhjhyu".toArray()    
    let encryptData: Array<UInt8> = encrypt(DES.desCbc, input)
    let decryptData: Array<UInt8> = decrypt(DES.desCbc,encryptData)  
    println("原数据: ${input.toString()}") 
    println("加密后数据: ${encryptData.toString()}") 
    println("解密后数据: ${decryptData.toString()}") 
    println("加密后数据 hex:${toHexString(encryptData)}")
}

public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "01234567".toArray()
    let iv: Array<UInt8> = "12345678".toArray()
    return  DES.encrypt(c, input, key, iv)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "01234567".toArray()
    let iv: Array<UInt8> = "12345678".toArray()
    return  DES.decrypt(c, input, key, iv)   
}
```
运行结果如下：

```
---DES.desEcb---
原数据: [104, 101, 108, 108, 111, 119, 111, 108, 114, 116, 121, 104, 106, 104, 121, 117]
加密后数据: [36, 82, 249, 162, 92, 4, 28, 106, 168, 179, 12, 138, 9, 12, 53, 136, 8, 187, 93, 182, 179, 124, 6, 215]
解密后数据: [104, 101, 108, 108, 111, 119, 111, 108, 114, 116, 121, 104, 106, 104, 121, 117]
加密后数据 hex:2452f9a25c041c6aa8b30c8a090c358808bb5db6b37c06d7
---DES.desCbc---
原数据: [104, 101, 108, 108, 111, 119, 111, 108, 114, 116, 121, 104, 106, 104, 121, 117]
加密后数据: [91, 68, 112, 118, 226, 212, 143, 240, 80, 163, 215, 34, 229, 128, 106, 181, 103, 96, 135, 83, 53, 247, 89, 68]
解密后数据: [104, 101, 108, 108, 111, 119, 111, 108, 114, 116, 121, 104, 106, 104, 121, 117]
加密后数据 hex:5b447076e2d48ff050a3d722e5806ab56760875335f75944
```

### 5.2 SM4

#### 5.2.1 主要接口

##### class SM4

加密和解密密钥 key 和偏移量 iv 不能使用同一个变量。

填充方式 padding 可选值如下：

```
public let EVP_PADDING_NO: Int32 = 0        // 如果加密的数据是 16（SM4 加密数据块长） 的倍数，用此 padding 比较准确
public let EVP_PADDING_PKCS7: Int32 = 1     // 安全填充方式
public let EVP_PADDING_ISO7816_4: Int32 = 2 // 安全填充方式
public let EVP_PADDING_ANSI923: Int32 = 3
public let EVP_PADDING_ISO10126: Int32 = 4
public let EVP_PADDING_ZERO: Int32 = 5
```

```
public class SM4 {
    public static let sm4Ecb: CIPHER
    public static let sm4Cbc: CIPHER
    public static let sm4Cfb128: CIPHER
    public static let sm4Ofb: CIPHER
    public static let sm4Ctr: CIPHER

    /*
     * 加密
     *
     * 参数 cipher - SM4算法类型（见 SM4 的静态成员变量）
     * 参数 input - 加密数据
     * 参数 key - 密钥 一般为 16 字节
     * 参数 iv - 偏移量 一般为 16 字节,使用 ecb 方式，设置 iv 无效 
     * 参数 padding - 填充方式
     *          默认 EVP_PADDING_PKCS7，建议选择安全填充方式
     * 返回值 Array<UInt8> - 加密后的数据
     */
    public static func encrypt(cipher: CIPHER, 
                        input: Array<UInt8>,
                        key: Array<UInt8>, 
                        iv: Array<UInt8>,
                        padding!: Int32 = EVP_PADDING_PKCS7): Array<UInt8>

    /*
     * 加密
     *
     * 参数 cipher - SM4算法类型（见 SM4 的静态成员变量）
     * 参数 input - 解密数据
     * 参数 key - 密钥 一般为 16 字节
     * 参数 iv - 偏移量 一般为 16 字节，使用 ecb 方式，设置 iv 无效 
     * 参数 padding - 填充方式
     *          默认 EVP_PADDING_PKCS7，建议选择安全填充方式
     * 返回值 Array<UInt8> - 解密后的数据
     */
    public static func decrypt(cipher: CIPHER, 
                        input: Array<UInt8>, 
                        key: Array<UInt8>, 
                        iv: Array<UInt8>,
                        padding!: Int32 = EVP_PADDING_PKCS7): Array<UInt8>
}
```

#### 5.2.1 示例

代码如下

```
from crypto4cj import symmetrycj.*
from encoding import hex.*

main() {   
    sm4Ecb() 
    sm4Cbc()
    return 0
}

public func sm4Ecb(): Unit {
    let input: Array<UInt8> = "hellowolrtyhjhyu".toArray()    
    let encryptData: Array<UInt8> = encrypt(SM4.sm4Ecb, input)
    let decryptData: Array<UInt8> = decrypt(SM4.sm4Ecb,encryptData) 
    println("---SM4.sm4Ecb---")
    println("原数据: ${input.toString()}") 
    println("加密后数据: ${encryptData.toString()}") 
    println("解密后数据: ${decryptData.toString()}") 
    println("加密后数据 hex:${toHexString(encryptData)}")
}

public func sm4Cbc(): Unit {
    let input: Array<UInt8> = "hellowolrtyhjhyu".toArray()    
    let encryptData: Array<UInt8> = encrypt(SM4.sm4Cbc, input)
    let decryptData: Array<UInt8> = decrypt(SM4.sm4Cbc,encryptData) 
    println("---SM4.sm4Cbc---") 
    println("原数据: ${input.toString()}") 
    println("加密后数据: ${encryptData.toString()}") 
    println("解密后数据: ${decryptData.toString()}") 
    println("加密后数据 hex:${toHexString(encryptData)}")
}
public func encrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "0123456701234567".toArray()
    let iv: Array<UInt8> = "1234567812345678".toArray()
    return  SM4.encrypt(c, input, key, iv)    
}

public func decrypt(c: CIPHER, input: Array<UInt8>): Array<UInt8> {
    let key: Array<UInt8> = "0123456701234567".toArray()
    let iv: Array<UInt8> = "1234567812345678".toArray()
    return  SM4.decrypt(c, input, key, iv)   
}
```
运行结果如下：

```
---SM4.sm4Ecb---
原数据: [104, 101, 108, 108, 111, 119, 111, 108, 114, 116, 121, 104, 106, 104, 121, 117]
加密后数据: [231, 213, 83, 105, 17, 146, 181, 136, 159, 185, 88, 9, 203, 208, 252, 132, 115, 113, 219, 174, 143, 164, 131, 44, 94, 35, 247, 224, 214, 47, 126, 107]
解密后数据: [104, 101, 108, 108, 111, 119, 111, 108, 114, 116, 121, 104, 106, 104, 121, 117]
加密后数据 hex:e7d553691192b5889fb95809cbd0fc847371dbae8fa4832c5e23f7e0d62f7e6b
---SM4.sm4Cbc---
原数据: [104, 101, 108, 108, 111, 119, 111, 108, 114, 116, 121, 104, 106, 104, 121, 117]
加密后数据: [176, 148, 189, 89, 205, 185, 143, 5, 209, 122, 32, 97, 118, 94, 179, 117, 170, 47, 139, 193, 151, 244, 78, 183, 161, 91, 96, 84, 105, 229, 182, 166]
解密后数据: [104, 101, 108, 108, 111, 119, 111, 108, 114, 116, 121, 104, 106, 104, 121, 117]
加密后数据 hex:b094bd59cdb98f05d17a2061765eb375aa2f8bc197f44eb7a15b605469e5b6a6
```

## 6 Digest 提供 Digest 摘要算法

### 6.1 DigestType 摘要类型

```
public class DigestType {
    public static let mdNull: DigestType
    public static let md4: DigestType
    public static let md5: DigestType
    public static let md5_sha1: DigestType
    public static let blake2b512: DigestType
    public static let blake2s256: DigestType
    public static let sha1: DigestType
    public static let sha224: DigestType
    public static let sha256: DigestType
    public static let sha384: DigestType
    public static let sha512: DigestType
    public static let sha512_224: DigestType
    public static let sha512_256: DigestType
    public static let sha3_224: DigestType
    public static let sha3_256: DigestType
    public static let sha3_384: DigestType
    public static let sha3_512: DigestType
    public static let shake128: DigestType
    public static let shake256: DigestType
    public static let mdc2: DigestType
    public static let ripemd160: DigestType
    public static let whirlpool: DigestType
    public static let sm3: DigestType

    /*
     * 获取摘要类型指针值
     * 
     * 返回值 UInt64
     */
    public func getEvpMd(): UInt64
    /*
     * 获得摘要结果长度
     * 
     * 返回值 Int32
     */
    public func getDigestSize(): Int32

    /*
     * 获得摘要 type id
     * 
     * 返回值 Int32
     */
    public func getDigestTypeId(): Int32
}
```
### 6.2 Digest 摘要

```
public class Digest {
    /*
     * 初始化摘要
     *
     * 参数 types - 摘要类型
     */
    public init(types: DigestType)

    /*
     * 摘要计算
     *
     * 参数 data - 需要进行摘要的数据
     * 返回值 Unit
     */
    public func update(data: Array<UInt8>): Unit

    /*
     * 摘要结果
     *
     * 返回值 Array<UInt8>
     */
    public func final(): Array<UInt8>
    
    /*
     * 摘要计算
     *
     * 参数 types - 摘要类型
     * 参数 data - 需要摘要的数据
     * 返回值 Array<UInt8>
     */
    public static func digest(types: DigestType, data: Array<UInt8>): Array<UInt8>
}
```

### 6.3 示例

#### 示例 1

```
from crypto4cj import digestcj.*
from encoding import hex.*

main() {
    var str: Array<UInt8> = "helloworld".toArray()
    let res: Array<UInt8> = Digest.digest(DigestType.md5, str)
    if(toHexString(res) != "fc5e038d38a57032085441e7fe7010b0") {
        return -1
    }
    return 0
}
```


运行结果如下：

```cangjie
0
```

#### 示例 2

```
from crypto4cj import digestcj.*
from encoding import hex.*

main() {
    var str1: Array<UInt8> = "helloworld".toArray()
    var str2: Array<UInt8> = "helloworld".toArray()
    var digest: Digest = Digest(DigestType.md5)
    digest.update(str1)
    digest.update(str2)
    let res: Array<UInt8> = digest.final()
    if(toHexString(res) != "8be363cf63c20050aaad7dbe737acd73") {
        return -1
    }
    return 0
}
```


运行结果如下：

```cangjie
0
```

## 7 RSA 提供 RSA 生成公私钥，加解密，签名验证

### 7.1 RSA

```
public class RSA {

    /*
     * 生成私钥
     *
     * 参数 bits - 生成私钥位数,一般为 1024、2048 比较安全
     * 返回值 RSAPrivateKey - 私钥
     */
    public static func generateKey(bits: Int32): RSAPrivateKey

    /*
     * 根据参数设置私钥
     *
     * 参数 n - 模数
     * 参数 e - 公钥指数
     * 参数 d - 私钥指数
     * 参数 p - 素数
     * 参数 q - 素数
     * 参数 dmp = (e^-1) % (p - 1) 可使用 bignum 方法 bnModInverse
     * 参数 dmq = (e^-1) % (q - 1) 可使用 bignum 方法 bnModInverse
     * 参数 iqmp - = (q^-1) % p 可使用 bignum 方法 bnModInverse
     * 返回值 RSAPrivateKey - 私钥
     */
    public static func setKey(n: Array<UInt8>,
                            e: Array<UInt8>,
                            d: Array<UInt8>,
                            p: Array<UInt8>,
                            q: Array<UInt8>,
                            dmp: Array<UInt8>,
                            dmq: Array<UInt8>,
                            iqmp: Array<UInt8>): RSAPrivateKey

    /*
     * 通过DER私钥数组设置私钥
     *
     * 参数 key - DER私钥数组
     * 返回值 RSAPrivateKey - 私钥
     */
    public static func setPrivateKey(key: Array<UInt8>): RSAPrivateKey

    /*
     * 通过 PKCS1 格式的密钥数组设置公钥钥
     *
     * 参数 key - PKCS1 DER公钥数组
     * 返回值 RSAPublicKey - 私钥
     */
    public static func setPublicKey(key: Array<UInt8>): RSAPublicKey

    /*
     * 通过 PKCS8 格式的密钥数组设置公钥钥
     *
     * 参数 key - PKCS8 DER公钥数组
     * 返回值 RSAPublicKey - 私钥
     */
    public static func setPkcs8PublicKey(key: Array<UInt8>): RSAPublicKey

    /*
     * 通过读取 密钥文件设置私钥
     *
     * 参数 f - 私钥文件路径
     * 参数 password - 私钥文件密码(可选择)
     * 返回值 RSAPrivateKey - 私钥
     */
    public static func readPriKeyfromFile(f: String, password!: String = ""): RSAPrivateKey

    /*
     * 通过读取 PKCS1 公钥文件设置公钥
     *
     * 参数 f - 公钥文件路径
     * 返回值 RSAPublicKey - 私钥
     */
    public static func readPubKeyfromFile(f: String): RSAPublicKey 

    /*
     * 通过读取 PKCS8 公钥文件设置公钥
     *
     * 参数 f - 公钥文件路径
     * 返回值 RSAPublicKey - 私钥
     */
    public static func readPkcs8PubKeyfromFile(f: String): RSAPublicKey 

    /*
     * 公钥加密
     *
     * 参数 inside - 待加密数据
     *       1. 小数据 (inside.size < padding.getFlen(rsa.getSize())) 直接加密
     *       2. 大数据 (inside.size > padding.getFlen(rsa.getSize())) 分段加密
     *          padding.getFlen(len) 单次加密数据的最大长度
     *             
     * 参数 padding - 填充模式，
     *      可选: RSA_PKCS1_PADDING/RSA_PKCS1_OAEP_PADDING/RSA_NO_PADDING
     * 参数 rsa - 公钥
     * 返回值 Array<UInt8> - 公钥加密后结果
     */
    public static func publicKeyEncrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPublicKey): Array<UInt8>

    /*
     * 私钥解密
     *
     * 参数 inside - 待解密数据
     *       1. 小数据 (inside.size < rsa.getSize()) 直接解密
     *       2. 大数据 (inside.size > rsa.getSize()) 分段解密
     *          len = rsa.getSize() 单次解密数据的最大长度
     *
     * 参数 padding - 填充模式需和加密填充模式一致
     * 参数 rsa - 私钥
     * 返回值 Array<UInt8> - 私钥解密后结果
     */
    public static func privateKeyDecrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPrivateKey): Array<UInt8>

    /*
     * 私钥加密
     *       1. 小数据 (inside.size < padding.getFlen(rsa.getSize())) 直接加密
     *       2. 大数据 (inside.size > padding.getFlen(rsa.getSize())) 分段加密
     *          padding.getFlen(len) 单次加密数据的最大长度
     *
     * 参数 inside - 待加密数据
     * 参数 padding - 填充模式，可选 RSA_PKCS1_PADDING/RSA_X931_PADDING/RSA_NO_PADDING
     * 参数 rsa - 私钥
     * 返回值 Array<UInt8> - 私钥加密后结果
     */
    public static func privateKeyEncrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPrivateKey): Array<UInt8>

    /*
     * 公钥解密
     *       1. 小数据 (inside.size < rsa.getSize()) 直接解密
     *       2. 大数据 (inside.size > rsa.getSize()) 分段解密
     *          len = rsa.getSize() 单次解密数据的最大长度
     *
     * 参数 inside - 待解密数据
     * 参数 padding - 填充模式需和加密填充模式一致
     * 参数 rsa - 公钥
     * 返回值 Array<UInt8> - 公钥解密后结果
     */
    public static func publicKeyDecrypt(inside: Array<UInt8>, padding: PADDING, rsa: RSAPublicKey): Array<UInt8>

    /*
     * 私钥签名
     *
     * 参数 types - 签名类型
     *   - mdc2、md4、md5、ripemd160、sha1、sha224、sha256、sha384、sha512、
     *   - sha512_224、sha512_256、sha3_224、sha3_256、sha3_384、sha3_512
     * 参数 data - 待签名的摘要数据
     * 参数 rsa - 私钥
     * 返回值 Array<UInt8> - 签名后数据
     */
    public static func sign(types: DigestType, data: Array<UInt8>, rsa: RSAPrivateKey): Array<UInt8>

    /*
     * 公钥验签
     *
     * 参数 types - 签名类型
     * 参数 data - 待签名的摘要数据
     * 参数 sigRet - 签名后的数据
     * 参数 rsa - 公钥
     * 返回值 Unit - 签名成功返回 Unit 
     *              失败报错: rsa verify error
     */
    public static func verify(types: DigestType, data: Array<UInt8>, sigRet: Array<UInt8>, rsa: RSAPublicKey): Unit
}
```

### 7.2 RSAPrivateKey

```
public class RSAPrivateKey {

    /*
     * 获取 PKCS1 格式的私钥数组
     *
     * 返回值 Array<UInt8>
     */
    public func getPrivateKey(): Array<UInt8>

    /*
     * 获取 PKCS8 格式的私钥数组
     *
     * 返回值 Array<UInt8>
     */
    public func getPkcs8PrivateKey(): Array<UInt8>

    /*
     * 获取 PKCS1 格式的公钥数组
     *
     * 返回值 Array<UInt8>
     */
    public func getPublicKey(): Array<UInt8>

    /*
     * 获取 PKCS8 格式的公钥数组
     *
     * 返回值 Array<UInt8>
     */
    public func getPkcs8PublicKey(): Array<UInt8>

    /*
     * 获取参数 n
     *
     * 返回值 Array<UInt8>
     */
    public func getN(): Array<UInt8>

    /*
     * 获取参数 e
     *
     * 返回值 Array<UInt8>
     */
    public func getE(): Array<UInt8>

    /*
     * 获取参数 d
     *
     * 返回值 Array<UInt8>
     */
    public func getD(): Array<UInt8>
    
    /*
     * 获取参数 p
     *
     * 返回值 Array<UInt8>
     */
    public func getP(): Array<UInt8>

    /*
     * 获取参数 q
     *
     * 返回值 Array<UInt8>
     */
    public func getQ(): Array<UInt8>

    /*
     * 获取参数 dmp
     *
     * 返回值 Array<UInt8>
     */
    public func getDmp(): Array<UInt8>

    /*
     * 获取参数 dmq
     *
     * 返回值 Array<UInt8>
     */
    public func getDmq(): Array<UInt8>

    /*
     * 获取参数 iqmp
     *
     * 返回值 Array<UInt8>
     */
    public func getIqmp(): Array<UInt8>

    /*
     * 获取私钥长度
     *
     * 返回值 Int32
     */
    public func getSize(): Int32

    /*
     * 将 PKCS1 格式的私钥写入文件
     *
     * 参数 f - 文件路径
     * 参数 enc - 加密方式
     * 参数 password - 文件密码
     * 返回值 Unit
     */
    public func writePriKeyToFile(f: String, enc!: CIPHER = CIPHER(0), password!: String = ""): Unit

    /*
     * 将 PKCS1 格式的私钥写入文件
     *
     * 参数 f - 文件路径
     * 参数 enc - 加密方式
     * 参数 password - 文件密码
     * 返回值 Unit
     */
    public func writePkcs8PriKeyToFile(f: String, enc!: CIPHER = CIPHER(0), password!: String = ""): Unit

    /*
     * 将 PKCS1 格式的公钥写入文件
     *
     * 参数 f - 文件路径
     * 返回值 Unit
     */
    public func writePubKeyToFile(f: String): Unit

    /*
     * 将 PKCS8 格式的公钥写入文件
     *
     * 参数 f - 文件路径
     * 返回值 Unit
     */
    public func writePkcs8PubKeyToFile(f: String): Unit

    /*
     * 释放私钥
     *
     * 返回值 Unit
     */
    public func free(): Unit 

}
```

### 7.3 RSAPublicKey

```
public class RSAPublicKey {
    /*
     * 获取 PKCS1 格式的公钥数组
     *
     * 返回值 Array<UInt8>
     */
    public func getPublicKey(): Array<UInt8>

    /*
     * 获取 PKCS8 格式的公钥数组
     *
     * 返回值 Array<UInt8>
     */
    public func getPkcs8PublicKey(): Array<UInt8>

    /*
     * 获取参数 n
     *
     * 返回值 Array<UInt8>
     */
    public func getN(): Array<UInt8>

    /*
     * 获取参数 e
     *
     * 返回值 Array<UInt8>
     */
    public func getE(): Array<UInt8>

    /*
     * 获取公钥长度
     *
     * 返回值 Int32
     */
    public func getSize(): Int32

    /*
     * 将 PKCS1 格式的公钥写入文件
     *
     * 参数 f - 文件路径
     * 返回值 Unit
     */
    public func writePubKeyToFile(f: String): Unit

    /*
     * 将 PKCS8 格式的公钥写入文件
     *
     * 参数 f - 文件路径
     * 返回值 Unit
     */
    public func writePkcs8PubKeyToFile(f: String): Unit

    /*
     * 释放公钥
     *
     * 返回值 Unit
     */
    public func free(): Unit

}
```

### 7.4 enum PADDING

```
public enum PADDING {
| RSA_PKCS1_PADDING
| RSA_NO_PADDING
| RSA_PKCS1_OAEP_PADDING
| RSA_X931_PADDING

    /*
     * 获取填充方式的单次加密数据的最大长度
     *    RSA_PKCS1_PADDING = rsaSize - 11
     *    RSA_NO_PADDING = rsaSize
     *    RSA_PKCS1_OAEP_PADDING = rsaSize - 42
     *    RSA_X931_PADDING = rsaSize - 2
     *
     * 参数 flen - 密钥长度 getSize
     * 返回值 Int32
     */
    public func getFlen(flen: Int32): Int32
}
```

### 7.5 示例

#### RSA 生成公私钥并将公私钥写入文件

```
from crypto4cj import rsacj.*
from crypto4cj import symmetrycj.*
from std import os.posix.*
from std import fs.*

main() {    
    var path: String = getcwd()   
    var rsa: RSAPrivateKey = RSA.generateKey(1024)
    let n: Array<UInt8> = rsa.getN()
    let e: Array<UInt8> = rsa.getE()
    let d: Array<UInt8> = rsa.getD()
    let p: Array<UInt8> = rsa.getP()
    let q: Array<UInt8> = rsa.getQ()
    let dmp: Array<UInt8> = rsa.getDmp()
    let dmq: Array<UInt8> = rsa.getDmq()
    let iqmp: Array<UInt8> = rsa.getIqmp()
    println("n: ${n}")
    println("e: ${e}")
    println("d: ${d}")
    println("p: ${p}")
    println("q: ${q}")
    println("dmp: ${dmp}")
    println("dmq: ${dmq}")
    println("iqmp: ${iqmp}")
    
    let priKey: Array<UInt8> = rsa.getPrivateKey()
    println("priKey: ${priKey}")
    let pubKey: Array<UInt8> = rsa.getPublicKey()
    println("pubKey: ${pubKey}")

    rsa.writePubKeyToFile("${path}/pub.pem")
    rsa.writePriKeyToFile("${path}/pri.pem", enc: DES.desEde3Ofb, password: "12345678")

    rsa.free()
    return 0
}
```
运行结果如下：

```cangjie
n: [201, 170, 87, 27, 225, 48, 127, 67, 179, 58, 250, 95, 194, 169, 229, 70, 210, 134, 108, 87, 137, 8, 189, 0, 220, 231, 125, 118, 156, 11, 171, 158, 150, 238, 146, 112, 98, 16, 191, 53, 116, 56, 163, 141, 119, 192, 236, 61, 224, 53, 50, 157, 233, 219, 217, 86, 175, 199, 74, 188, 123, 138, 146, 146, 128, 26, 239, 96, 132, 177, 121, 74, 189, 25, 171, 164, 39, 6, 86, 102, 110, 166, 132, 142, 238, 82, 247, 51, 205, 219, 168, 205, 63, 15, 21, 6, 123, 85, 114, 218, 147, 224, 44, 58, 145, 99, 149, 156, 151, 91, 7, 236, 88, 177, 99, 106, 133, 168, 116, 233, 215, 156, 216, 7, 64, 172, 65, 177]
e: [1, 0, 1]
d: [41, 255, 31, 68, 223, 16, 138, 112, 62, 210, 249, 113, 23, 200, 233, 198, 101, 241, 56, 126, 194, 58, 223, 161, 94, 95, 150, 241, 44, 110, 1, 191, 117, 15, 25, 207, 237, 156, 47, 53, 162, 142, 105, 0, 252, 255, 96, 51, 66, 141, 209, 140, 177, 54, 231, 123, 245, 255, 58, 193, 37, 185, 37, 236, 157, 52, 233, 12, 51, 52, 174, 46, 108, 183, 107, 209, 7, 193, 252, 214, 19, 173, 88, 196, 104, 70, 174, 226, 202, 147, 178, 89, 237, 82, 145, 106, 206, 152, 136, 79, 197, 96, 65, 195, 4, 201, 17, 231, 121, 164, 137, 128, 251, 206, 10, 220, 56, 254, 48, 108, 155, 151, 242, 130, 245, 192, 35, 65]
p: [252, 187, 115, 58, 42, 204, 64, 233, 116, 20, 25, 117, 231, 202, 1, 62, 48, 9, 7, 31, 53, 223, 81, 34, 218, 35, 210, 76, 171, 129, 223, 140, 4, 15, 158, 152, 11, 12, 196, 191, 160, 133, 120, 235, 41, 179, 19, 84, 197, 225, 187, 161, 3, 215, 169, 192, 166, 188, 215, 176, 68, 150, 114, 111]
q: [204, 69, 219, 144, 246, 138, 66, 57, 195, 245, 206, 11, 170, 158, 252, 43, 214, 28, 52, 198, 111, 80, 179, 100, 206, 174, 151, 133, 175, 58, 102, 114, 92, 204, 192, 152, 182, 36, 154, 35, 123, 229, 48, 125, 151, 114, 121, 189, 150, 187, 31, 87, 99, 232, 160, 87, 123, 209, 161, 153, 39, 216, 29, 223]
dmp: [247, 225, 134, 239, 219, 64, 64, 190, 121, 10, 169, 186, 58, 32, 168, 61, 109, 113, 189, 89, 128, 70, 75, 87, 42, 171, 141, 189, 131, 78, 59, 139, 34, 4, 139, 225, 198, 156, 188, 112, 211, 41, 118, 98, 248, 160, 90, 106, 128, 55, 154, 7, 32, 52, 171, 155, 120, 46, 170, 66, 137, 211, 33, 227]
dmq: [189, 94, 41, 141, 58, 176, 179, 114, 63, 178, 216, 191, 193, 253, 191, 2, 152, 107, 239, 148, 225, 206, 235, 111, 145, 151, 19, 74, 208, 70, 16, 129, 6, 124, 158, 51, 51, 239, 188, 161, 22, 147, 66, 159, 187, 77, 89, 132, 163, 126, 119, 48, 153, 163, 39, 57, 210, 196, 100, 205, 201, 189, 52, 251]
iqmp: [215, 198, 223, 87, 86, 123, 138, 11, 27, 88, 250, 111, 229, 229, 168, 255, 90, 147, 46, 45, 81, 63, 255, 163, 101, 20, 98, 73, 56, 117, 153, 168, 65, 94, 125, 70, 72, 103, 76, 30, 101, 34, 61, 245, 45, 127, 176, 132, 173, 165, 48, 118, 49, 142, 126, 81, 248, 147, 195, 234, 132, 198, 203, 138]
priKey: [48, 130, 2, 94, 2, 1, 0, 2, 129, 129, 0, 201, 170, 87, 27, 225, 48, 127, 67, 179, 58, 250, 95, 194, 169, 229, 70, 210, 134, 108, 87, 137, 8, 189, 0, 220, 231, 125, 118, 156, 11, 171, 158, 150, 238, 146, 112, 98, 16, 191, 53, 116, 56, 163, 141, 119, 192, 236, 61, 224, 53, 50, 157, 233, 219, 217, 86, 175, 199, 74, 188, 123, 138, 146, 146, 128, 26, 239, 96, 132, 177, 121, 74, 189, 25, 171, 164, 39, 6, 86, 102, 110, 166, 132, 142, 238, 82, 247, 51, 205, 219, 168, 205, 63, 15, 21, 6, 123, 85, 114, 218, 147, 224, 44, 58, 145, 99, 149, 156, 151, 91, 7, 236, 88, 177, 99, 106, 133, 168, 116, 233, 215, 156, 216, 7, 64, 172, 65, 177, 2, 3, 1, 0, 1, 2, 129, 128, 41, 255, 31, 68, 223, 16, 138, 112, 62, 210, 249, 113, 23, 200, 233, 198, 101, 241, 56, 126, 194, 58, 223, 161, 94, 95, 150, 241, 44, 110, 1, 191, 117, 15, 25, 207, 237, 156, 47, 53, 162, 142, 105, 0, 252, 255, 96, 51, 66, 141, 209, 140, 177, 54, 231, 123, 245, 255, 58, 193, 37, 185, 37, 236, 157, 52, 233, 12, 51, 52, 174, 46, 108, 183, 107, 209, 7, 193, 252, 214, 19, 173, 88, 196, 104, 70, 174, 226, 202, 147, 178, 89, 237, 82, 145, 106, 206, 152, 136, 79, 197, 96, 65, 195, 4, 201, 17, 231, 121, 164, 137, 128, 251, 206, 10, 220, 56, 254, 48, 108, 155, 151, 242, 130, 245, 192, 35, 65, 2, 65, 0, 252, 187, 115, 58, 42, 204, 64, 233, 116, 20, 25, 117, 231, 202, 1, 62, 48, 9, 7, 31, 53, 223, 81, 34, 218, 35, 210, 76, 171, 129, 223, 140, 4, 15, 158, 152, 11, 12, 196, 191, 160, 133, 120, 235, 41, 179, 19, 84, 197, 225, 187, 161, 3, 215, 169, 192, 166, 188, 215, 176, 68, 150, 114, 111, 2, 65, 0, 204, 69, 219, 144, 246, 138, 66, 57, 195, 245, 206, 11, 170, 158, 252, 43, 214, 28, 52, 198, 111, 80, 179, 100, 206, 174, 151, 133, 175, 58, 102, 114, 92, 204, 192, 152, 182, 36, 154, 35, 123, 229, 48, 125, 151, 114, 121, 189, 150, 187, 31, 87, 99, 232, 160, 87, 123, 209, 161, 153, 39, 216, 29, 223, 2, 65, 0, 247, 225, 134, 239, 219, 64, 64, 190, 121, 10, 169, 186, 58, 32, 168, 61, 109, 113, 189, 89, 128, 70, 75, 87, 42, 171, 141, 189, 131, 78, 59, 139, 34, 4, 139, 225, 198, 156, 188, 112, 211, 41, 118, 98, 248, 160, 90, 106, 128, 55, 154, 7, 32, 52, 171, 155, 120, 46, 170, 66, 137, 211, 33, 227, 2, 65, 0, 189, 94, 41, 141, 58, 176, 179, 114, 63, 178, 216, 191, 193, 253, 191, 2, 152, 107, 239, 148, 225, 206, 235, 111, 145, 151, 19, 74, 208, 70, 16, 129, 6, 124, 158, 51, 51, 239, 188, 161, 22, 147, 66, 159, 187, 77, 89, 132, 163, 126, 119, 48, 153, 163, 39, 57, 210, 196, 100, 205, 201, 189, 52, 251, 2, 65, 0, 215, 198, 223, 87, 86, 123, 138, 11, 27, 88, 250, 111, 229, 229, 168, 255, 90, 147, 46, 45, 81, 63, 255, 163, 101, 20, 98, 73, 56, 117, 153, 168, 65, 94, 125, 70, 72, 103, 76, 30, 101, 34, 61, 245, 45, 127, 176, 132, 173, 165, 48, 118, 49, 142, 126, 81, 248, 147, 195, 234, 132, 198, 203, 138]
pubKey: [48, 129, 137, 2, 129, 129, 0, 201, 170, 87, 27, 225, 48, 127, 67, 179, 58, 250, 95, 194, 169, 229, 70, 210, 134, 108, 87, 137, 8, 189, 0, 220, 231, 125, 118, 156, 11, 171, 158, 150, 238, 146, 112, 98, 16, 191, 53, 116, 56, 163, 141, 119, 192, 236, 61, 224, 53, 50, 157, 233, 219, 217, 86, 175, 199, 74, 188, 123, 138, 146, 146, 128, 26, 239, 96, 132, 177, 121, 74, 189, 25, 171, 164, 39, 6, 86, 102, 110, 166, 132, 142, 238, 82, 247, 51, 205, 219, 168, 205, 63, 15, 21, 6, 123, 85, 114, 218, 147, 224, 44, 58, 145, 99, 149, 156, 151, 91, 7, 236, 88, 177, 99, 106, 133, 168, 116, 233, 215, 156, 216, 7, 64, 172, 65, 177, 2, 3, 1, 0, 1]
```

#### RSA 公钥加密私钥解密（小数据)

私钥加密公钥解密与此类似

```
from crypto4cj import rsacj.*

main() {    
    let pri: Array<UInt8> =[
        48, 130, 2, 92, 2, 1, 0, 2, 129, 129, 0, 218, 135, 227, 194, 105, 61, 238, 229, 
        234, 42, 72, 144, 42, 250, 38, 137, 107, 132, 38, 111, 123, 19, 214, 35, 166, 15,
        82, 1, 93, 178, 157, 20, 189, 227, 165, 125, 207, 4, 88, 78, 162, 244, 165, 174,
        58, 66, 104, 218, 114, 253, 109, 148, 22, 91, 169, 128, 236, 149, 176, 92, 33, 
        156, 139, 135, 246, 245, 97, 102, 202, 77, 105, 31, 122, 116, 225, 208, 37, 178,
        3, 43, 37, 205, 18, 13, 100, 8, 174, 108, 7, 41, 199, 229, 147, 13, 178, 196, 
        8, 65, 106, 10, 183, 90, 244, 251, 220, 186, 169, 120, 28, 24, 246, 110, 142, 
        105, 46, 98, 32, 17, 129, 145, 210, 65, 249, 227, 33, 2, 27, 185, 2, 1, 3, 2, 
        129, 129, 0, 145, 175, 237, 44, 70, 41, 73, 238, 156, 28, 48, 96, 28, 166, 196,
        91, 157, 2, 196, 74, 82, 13, 57, 109, 25, 95, 140, 0, 233, 33, 190, 13, 211, 
        237, 24, 254, 138, 2, 229, 137, 193, 248, 110, 116, 38, 214, 240, 145, 161, 254, 
        73, 13, 100, 61, 27, 171, 72, 99, 202, 232, 22, 104, 93, 4, 19, 180, 157, 18, 
        228, 155, 153, 225, 246, 60, 235, 75, 187, 2, 2, 255, 115, 128, 28, 79, 78, 97, 
        199, 118, 59, 147, 156, 179, 156, 247, 100, 58, 113, 150, 54, 241, 47, 87, 167, 
        234, 125, 167, 98, 196, 209, 93, 194, 226, 158, 219, 159, 154, 222, 102, 166, 
        15, 188, 165, 153, 231, 45, 45, 87, 163, 2, 65, 0, 245, 208, 73, 78, 10, 130, 
        179, 5, 235, 9, 16, 72, 29, 166, 20, 75, 47, 253, 159, 231, 159, 246, 28, 211, 
        225, 230, 35, 170, 47, 140, 56, 61, 32, 74, 122, 254, 129, 73, 180, 45, 166, 
        58, 224, 146, 11, 234, 172, 64, 116, 30, 137, 139, 220, 147, 150, 131, 11, 55, 
        129, 90, 133, 8, 122, 127, 2, 65, 0, 227, 150, 44, 124, 104, 225, 79, 70, 158, 
        16, 112, 150, 111, 136, 234, 96, 200, 143, 71, 174, 206, 127, 230, 102, 203, 
        230, 57, 45, 248, 14, 100, 47, 61, 149, 156, 162, 111, 13, 196, 238, 122, 4, 
        180, 190, 214, 33, 165, 218, 44, 1, 53, 109, 245, 227, 241, 247, 44, 18, 17, 
        173, 216, 53, 157, 199, 2, 65, 0, 163, 224, 48, 222, 177, 172, 119, 89, 71, 
        91, 96, 48, 19, 196, 13, 135, 117, 83, 191, 239, 191, 249, 104, 141, 65, 68, 
        23, 198, 202, 93, 122, 211, 106, 220, 81, 255, 0, 219, 205, 115, 196, 39, 64, 
        97, 93, 71, 29, 128, 77, 105, 177, 7, 232, 98, 100, 87, 92, 207, 171, 145, 174, 
        5, 166, 255, 2, 65, 0, 151, 185, 114, 253, 155, 64, 223, 132, 105, 96, 75, 14, 
        245, 5, 241, 149, 219, 10, 47, 201, 222, 255, 238, 239, 50, 153, 123, 115, 250, 
        180, 66, 202, 41, 14, 104, 108, 74, 9, 45, 244, 81, 88, 120, 127, 57, 107, 195, 
        230, 200, 0, 206, 73, 78, 151, 246, 164, 200, 12, 11, 201, 58, 206, 105, 47, 2, 
        64, 32, 24, 155, 16, 110, 103, 52, 8, 123, 44, 18, 132, 54, 25, 9, 146, 15, 185, 
        184, 118, 107, 124, 196, 24, 212, 51, 32, 166, 34, 207, 174, 172, 186, 221, 2, 
        120, 97, 18, 178, 75, 8, 195, 250, 60, 252, 152, 100, 136, 131, 145, 157, 197, 
        50, 152, 241, 65, 93, 124, 235, 239, 241, 122, 91, 114]

    let pub: Array<UInt8> = [
        48, 129, 135, 2, 129, 129, 0, 218, 135, 227, 194, 105, 61, 238, 229, 234,
        42, 72, 144, 42, 250, 38, 137, 107, 132, 38, 111, 123, 19, 214, 35, 166, 
        15, 82, 1, 93, 178, 157, 20, 189, 227, 165, 125, 207, 4, 88, 78, 162, 244,
        165, 174, 58, 66, 104, 218, 114, 253, 109, 148, 22, 91, 169, 128, 236, 149, 
        176, 92, 33, 156, 139, 135, 246, 245, 97, 102, 202, 77, 105, 31, 122, 116, 
        225, 208, 37, 178, 3, 43, 37, 205, 18, 13, 100, 8, 174, 108, 7, 41, 199, 
        229, 147, 13, 178, 196, 8, 65, 106, 10, 183, 90, 244, 251, 220, 186, 169,
        120, 28, 24, 246, 110, 142, 105, 46, 98, 32, 17, 129, 145, 210, 65, 249, 
        227, 33, 2, 27, 185, 2, 1, 3
    ]
    var prik: RSAPrivateKey = RSA.setPrivateKey(pri)
    var pubk: RSAPublicKey = RSA.setPublicKey(pub)
    let datas: Array<UInt8> = "sffsaffsafscxaffsaffsaffsaffsaffsaffsafaffsaffsffsaffsffsaff".toArray()
    
    rsaPubEnc(datas, prik, pubk, RSA_PKCS1_PADDING)
    //rsaPubEnc(datas, prik, pubk, RSA_PKCS1_OAEP_PADDING)
    //rsaPubEnc(datas, prik, pubk, RSA_NO_PADDING)

    return 0
}

func rsaPubEnc(datas: Array<UInt8>, prik: RSAPrivateKey, pubk: RSAPublicKey, padding: PADDING): Int32 {
    let encryptDatas: Array<UInt8> = RSA.publicKeyEncrypt(datas, padding, pubk)
    println("原数据：${datas}")
    println("加密后数据：${encryptDatas}")
    println("加密后数据长度：${encryptDatas.size}")

    let decryptDatas: Array<UInt8> = RSA.privateKeyDecrypt(encryptDatas, padding, prik)
    println("解密后数据：${decryptDatas}")

    if(datas != decryptDatas) {
        return -1
    }
    return 0
}
```
运行结果如下：

```cangjie
原数据：[115, 102, 102, 115, 97, 102, 102, 115, 97, 102, 115, 99, 120, 97, 102, 102, 115, 97, 102, 102, 115, 97, 102, 102, 115, 97, 102, 102, 115, 97, 102, 102, 115, 97, 102, 102, 115, 97, 102, 97, 102, 102, 115, 97, 102, 102, 115, 102, 102, 115, 97, 102, 102, 115, 102, 102, 115, 97, 102, 102]
加密后数据：[24, 119, 174, 170, 46, 243, 161, 26, 65, 149, 1, 19, 119, 75, 82, 56, 81, 134, 72, 241, 45, 140, 27, 238, 251, 236, 227, 208, 79, 4, 52, 176, 228, 193, 224, 168, 241, 226, 160, 124, 7, 44, 205, 111, 70, 156, 76, 148, 8, 32, 133, 230, 119, 212, 205, 213, 77, 1, 50, 62, 65, 123, 201, 34, 134, 244, 25, 18, 67, 240, 224, 20, 107, 62, 253, 98, 140, 189, 132, 173, 115, 232, 29, 162, 75, 87, 95, 151, 195, 112, 140, 115, 46, 77, 236, 122, 172, 88, 148, 88, 75, 86, 69, 93, 207, 145, 164, 219, 107, 231, 98, 193, 84, 88, 230, 223, 227, 255, 77, 211, 248, 58, 92, 154, 231, 93, 21, 92]
加密后数据长度：128
解密后数据：[115, 102, 102, 115, 97, 102, 102, 115, 97, 102, 115, 99, 120, 97, 102, 102, 115, 97, 102, 102, 115, 97, 102, 102, 115, 97, 102, 102, 115, 97, 102, 102, 115, 97, 102, 102, 115, 97, 102, 97, 102, 102, 115, 97, 102, 102, 115, 102, 102, 115, 97, 102, 102, 115, 102, 102, 115, 97, 102, 102]
```

#### RSA 公钥加密私钥解密（大数据）

私钥加密公钥解密与此类似

```
from crypto4cj import rsacj.*
from std import collection.*

main() {    
    let pri: Array<UInt8> =[
        48, 130, 2, 92, 2, 1, 0, 2, 129, 129, 0, 218, 135, 227, 194, 105, 61, 238, 229, 
        234, 42, 72, 144, 42, 250, 38, 137, 107, 132, 38, 111, 123, 19, 214, 35, 166, 15,
        82, 1, 93, 178, 157, 20, 189, 227, 165, 125, 207, 4, 88, 78, 162, 244, 165, 174,
        58, 66, 104, 218, 114, 253, 109, 148, 22, 91, 169, 128, 236, 149, 176, 92, 33, 
        156, 139, 135, 246, 245, 97, 102, 202, 77, 105, 31, 122, 116, 225, 208, 37, 178,
        3, 43, 37, 205, 18, 13, 100, 8, 174, 108, 7, 41, 199, 229, 147, 13, 178, 196, 
        8, 65, 106, 10, 183, 90, 244, 251, 220, 186, 169, 120, 28, 24, 246, 110, 142, 
        105, 46, 98, 32, 17, 129, 145, 210, 65, 249, 227, 33, 2, 27, 185, 2, 1, 3, 2, 
        129, 129, 0, 145, 175, 237, 44, 70, 41, 73, 238, 156, 28, 48, 96, 28, 166, 196,
        91, 157, 2, 196, 74, 82, 13, 57, 109, 25, 95, 140, 0, 233, 33, 190, 13, 211, 
        237, 24, 254, 138, 2, 229, 137, 193, 248, 110, 116, 38, 214, 240, 145, 161, 254, 
        73, 13, 100, 61, 27, 171, 72, 99, 202, 232, 22, 104, 93, 4, 19, 180, 157, 18, 
        228, 155, 153, 225, 246, 60, 235, 75, 187, 2, 2, 255, 115, 128, 28, 79, 78, 97, 
        199, 118, 59, 147, 156, 179, 156, 247, 100, 58, 113, 150, 54, 241, 47, 87, 167, 
        234, 125, 167, 98, 196, 209, 93, 194, 226, 158, 219, 159, 154, 222, 102, 166, 
        15, 188, 165, 153, 231, 45, 45, 87, 163, 2, 65, 0, 245, 208, 73, 78, 10, 130, 
        179, 5, 235, 9, 16, 72, 29, 166, 20, 75, 47, 253, 159, 231, 159, 246, 28, 211, 
        225, 230, 35, 170, 47, 140, 56, 61, 32, 74, 122, 254, 129, 73, 180, 45, 166, 
        58, 224, 146, 11, 234, 172, 64, 116, 30, 137, 139, 220, 147, 150, 131, 11, 55, 
        129, 90, 133, 8, 122, 127, 2, 65, 0, 227, 150, 44, 124, 104, 225, 79, 70, 158, 
        16, 112, 150, 111, 136, 234, 96, 200, 143, 71, 174, 206, 127, 230, 102, 203, 
        230, 57, 45, 248, 14, 100, 47, 61, 149, 156, 162, 111, 13, 196, 238, 122, 4, 
        180, 190, 214, 33, 165, 218, 44, 1, 53, 109, 245, 227, 241, 247, 44, 18, 17, 
        173, 216, 53, 157, 199, 2, 65, 0, 163, 224, 48, 222, 177, 172, 119, 89, 71, 
        91, 96, 48, 19, 196, 13, 135, 117, 83, 191, 239, 191, 249, 104, 141, 65, 68, 
        23, 198, 202, 93, 122, 211, 106, 220, 81, 255, 0, 219, 205, 115, 196, 39, 64, 
        97, 93, 71, 29, 128, 77, 105, 177, 7, 232, 98, 100, 87, 92, 207, 171, 145, 174, 
        5, 166, 255, 2, 65, 0, 151, 185, 114, 253, 155, 64, 223, 132, 105, 96, 75, 14, 
        245, 5, 241, 149, 219, 10, 47, 201, 222, 255, 238, 239, 50, 153, 123, 115, 250, 
        180, 66, 202, 41, 14, 104, 108, 74, 9, 45, 244, 81, 88, 120, 127, 57, 107, 195, 
        230, 200, 0, 206, 73, 78, 151, 246, 164, 200, 12, 11, 201, 58, 206, 105, 47, 2, 
        64, 32, 24, 155, 16, 110, 103, 52, 8, 123, 44, 18, 132, 54, 25, 9, 146, 15, 185, 
        184, 118, 107, 124, 196, 24, 212, 51, 32, 166, 34, 207, 174, 172, 186, 221, 2, 
        120, 97, 18, 178, 75, 8, 195, 250, 60, 252, 152, 100, 136, 131, 145, 157, 197, 
        50, 152, 241, 65, 93, 124, 235, 239, 241, 122, 91, 114]

    let pub: Array<UInt8> = [
        48, 129, 135, 2, 129, 129, 0, 218, 135, 227, 194, 105, 61, 238, 229, 234,
        42, 72, 144, 42, 250, 38, 137, 107, 132, 38, 111, 123, 19, 214, 35, 166, 
        15, 82, 1, 93, 178, 157, 20, 189, 227, 165, 125, 207, 4, 88, 78, 162, 244,
        165, 174, 58, 66, 104, 218, 114, 253, 109, 148, 22, 91, 169, 128, 236, 149, 
        176, 92, 33, 156, 139, 135, 246, 245, 97, 102, 202, 77, 105, 31, 122, 116, 
        225, 208, 37, 178, 3, 43, 37, 205, 18, 13, 100, 8, 174, 108, 7, 41, 199, 
        229, 147, 13, 178, 196, 8, 65, 106, 10, 183, 90, 244, 251, 220, 186, 169,
        120, 28, 24, 246, 110, 142, 105, 46, 98, 32, 17, 129, 145, 210, 65, 249, 
        227, 33, 2, 27, 185, 2, 1, 3
    ]
    var prik: RSAPrivateKey = RSA.setPrivateKey(pri)
    var pubk: RSAPublicKey = RSA.setPublicKey(pub)
    let datas: Array<UInt8> = """
    The EVP interface supports the ability to perform authenticated encryption and decryption, 
    as well as the option to attach unencrypted, associated data to the message. 
    Such Authenticated-Encryption with Associated-Data (AEAD) schemes provide confidentiality by encrypting the data, 
    and also provide authenticity assurances by creating a MAC tag over the encrypted data. 
    The MAC tag will ensure the data is not accidentally altered or maliciously tampered during transmission and storage.
    """.toArray()

    diffPadding(datas, prik, pubk, RSA_PKCS1_PADDING)
    //diffPadding(datas, prik, pubk, RSA_PKCS1_OAEP_PADDING)
    //diffPadding(datas, prik, pubk, RSA_NO_PADDING)

    return 0
}

func diffPadding(datas: Array<UInt8>, prik: RSAPrivateKey, pubk: RSAPublicKey, padding: PADDING): Int32 {
    let encryptDatas: Array<UInt8> = pubKeyEncrypt(datas, pubk, padding)
    println("原数据：${datas}")
    println("加密后数据：${encryptDatas}")
    println("加密后数据长度：${encryptDatas.size}")

    let decryptDatas: Array<UInt8> = priKeyDecrypt(encryptDatas, prik, padding)
    println("解密后数据：${decryptDatas}")
    if(datas != decryptDatas) {
        return -1
    }
    return 0
}

// 数据量大，需要进行分段加解密
//公钥加密
func pubKeyEncrypt(datas: Array<UInt8>, pubk: RSAPublicKey, padding: PADDING): Array<UInt8> {
    let result: ArrayList<UInt8> = ArrayList<UInt8>()
    var pos: Int64 = 0
    let len: Int32 = pubk.getSize() // 获取RSA单次可以处理的数据的最大长度
    let block_len = padding.getFlen(len)   // 单次加密数据的最大长度   
    var sub_str: Array<UInt8>
    while(pos < datas.size) {
        if (pos + Int64(block_len) > datas.size) {
            sub_str = datas.slice(pos, datas.size - pos)
        } else {
            sub_str = datas.slice(pos, Int64(block_len))
        } 
        result.appendAll(RSA.publicKeyEncrypt(sub_str, padding, pubk))
        pos += Int64(block_len)
    }

    return result.toArray()
}

func priKeyDecrypt(datas: Array<UInt8>, prik: RSAPrivateKey, padding: PADDING): Array<UInt8> {
    let result: ArrayList<UInt8> = ArrayList<UInt8>()
    var pos: Int64 = 0
    let len: Int32 = prik.getSize() // 获取RSA单次可以处理的数据的最大长度,由于加密后长度始终为len的倍数
    var sub_str: Array<UInt8>
    while(pos < datas.size) {
        sub_str = datas.slice(pos, Int64(len))
        result.appendAll(RSA.privateKeyDecrypt(sub_str, padding, prik))
        pos += Int64(len)
    }
      
    return result.toArray()
}
```

运行结果如下：

```
原数据：[32, 32, 32, 32, 84, 104, 101, 32, 69, 86, 80, 32, 105, 110, 116, 101, 114, 102, 97, 99, 101, 32, 115, 117, 112, 112, 111, 114, 116, 115, 32, 116, 104, 101, 32, 97, 98, 105, 108, 105, 116, 121, 32, 116, 111, 32, 112, 101, 114, 102, 111, 114, 109, 32, 97, 117, 116, 104, 101, 110, 116, 105, 99, 97, 116, 101, 100, 32, 101, 110, 99, 114, 121, 112, 116, 105, 111, 110, 32, 97, 110, 100, 32, 100, 101, 99, 114, 121, 112, 116, 105, 111, 110, 44, 32, 10, 32, 32, 32, 32, 97, 115, 32, 119, 101, 108, 108, 32, 97, 115, 32, 116, 104, 101, 32, 111, 112, 116, 105, 111, 110, 32, 116, 111, 32, 97, 116, 116, 97, 99, 104, 32, 117, 110, 101, 110, 99, 114, 121, 112, 116, 101, 100, 44, 32, 97, 115, 115, 111, 99, 105, 97, 116, 101, 100, 32, 100, 97, 116, 97, 32, 116, 111, 32, 116, 104, 101, 32, 109, 101, 115, 115, 97, 103, 101, 46, 32, 10, 32, 32, 32, 32, 83, 117, 99, 104, 32, 65, 117, 116, 104, 101, 110, 116, 105, 99, 97, 116, 101, 100, 45, 69, 110, 99, 114, 121, 112, 116, 105, 111, 110, 32, 119, 105, 116, 104, 32, 65, 115, 115, 111, 99, 105, 97, 116, 101, 100, 45, 68, 97, 116, 97, 32, 40, 65, 69, 65, 68, 41, 32, 115, 99, 104, 101, 109, 101, 115, 32, 112, 114, 111, 118, 105, 100, 101, 32, 99, 111, 110, 102, 105, 100, 101, 110, 116, 105, 97, 108, 105, 116, 121, 32, 98, 121, 32, 101, 110, 99, 114, 121, 112, 116, 105, 110, 103, 32, 116, 104, 101, 32, 100, 97, 116, 97, 44, 32, 10, 32, 32, 32, 32, 97, 110, 100, 32, 97, 108, 115, 111, 32, 112, 114, 111, 118, 105, 100, 101, 32, 97, 117, 116, 104, 101, 110, 116, 105, 99, 105, 116, 121, 32, 97, 115, 115, 117, 114, 97, 110, 99, 101, 115, 32, 98, 121, 32, 99, 114, 101, 97, 116, 105, 110, 103, 32, 97, 32, 77, 65, 67, 32, 116, 97, 103, 32, 111, 118, 101, 114, 32, 116, 104, 101, 32, 101, 110, 99, 114, 121, 112, 116, 101, 100, 32, 100, 97, 116, 97, 46, 32, 10, 32, 32, 32, 32, 84, 104, 101, 32, 77, 65, 67, 32, 116, 97, 103, 32, 119, 105, 108, 108, 32, 101, 110, 115, 117, 114, 101, 32, 116, 104, 101, 32, 100, 97, 116, 97, 32, 105, 115, 32, 110, 111, 116, 32, 97, 99, 99, 105, 100, 101, 110, 116, 97, 108, 108, 121, 32, 97, 108, 116, 101, 114, 101, 100, 32, 111, 114, 32, 109, 97, 108, 105, 99, 105, 111, 117, 115, 108, 121, 32, 116, 97, 109, 112, 101, 114, 101, 100, 32, 100, 117, 114, 105, 110, 103, 32, 116, 114, 97, 110, 115, 109, 105, 115, 115, 105, 111, 110, 32, 97, 110, 100, 32, 115, 116, 111, 114, 97, 103, 101, 46, 10, 32, 32, 32, 32]
加密后数据：[12, 174, 221, 86, 192, 201, 108, 63, 97, 239, 200, 129, 36, 186, 231, 135, 60, 85, 147, 71, 5, 24, 177, 250, 48, 68, 114, 180, 142, 68, 106, 129, 178, 37, 213, 109, 75, 167, 82, 233, 76, 138, 123, 84, 48, 9, 196, 37, 154, 6, 233, 58, 123, 81, 135, 54, 243, 27, 85, 104, 201, 36, 127, 246, 23, 123, 221, 0, 220, 147, 170, 128, 170, 238, 226, 108, 225, 152, 125, 60, 16, 218, 142, 24, 161, 67, 244, 186, 169, 173, 162, 219, 155, 99, 220, 130, 237, 28, 180, 32, 178, 79, 215, 127, 232, 191, 118, 186, 48, 90, 126, 165, 189, 148, 78, 130, 203, 246, 164, 54, 35, 77, 24, 39, 219, 19, 191, 30, 53, 229, 74, 232, 93, 53, 24, 40, 168, 25, 141, 174, 32, 233, 255, 174, 25, 211, 137, 191, 51, 0, 11, 250, 20, 52, 219, 0, 247, 185, 138, 50, 227, 151, 132, 80, 251, 105, 225, 224, 30, 255, 35, 40, 192, 5, 38, 92, 18, 6, 83, 150, 70, 155, 248, 221, 213, 71, 113, 199, 9, 111, 103, 32, 42, 38, 193, 81, 158, 71, 74, 11, 183, 207, 52, 4, 220, 41, 148, 210, 126, 252, 192, 11, 2, 19, 77, 252, 220, 215, 170, 125, 146, 246, 195, 101, 82, 17, 92, 143, 243, 201, 174, 0, 141, 54, 4, 68, 175, 49, 248, 178, 81, 33, 192, 94, 244, 112, 179, 241, 175, 207, 152, 176, 122, 186, 53, 140, 79, 209, 208, 122, 97, 96, 107, 175, 140, 1, 231, 32, 241, 153, 117, 176, 173, 147, 218, 181, 128, 169, 108, 186, 164, 6, 199, 80, 44, 41, 47, 155, 239, 243, 161, 22, 70, 247, 156, 206, 107, 103, 147, 110, 87, 233, 4, 130, 198, 179, 167, 252, 145, 20, 81, 172, 179, 161, 84, 226, 139, 171, 247, 45, 9, 134, 118, 105, 9, 131, 83, 114, 54, 118, 16, 120, 130, 143, 160, 242, 130, 222, 92, 97, 185, 167, 50, 59, 59, 120, 127, 85, 137, 223, 41, 184, 229, 30, 99, 71, 41, 202, 11, 112, 115, 11, 69, 93, 148, 113, 116, 64, 42, 138, 109, 114, 60, 73, 212, 246, 124, 115, 240, 231, 146, 126, 15, 186, 108, 25, 198, 210, 38, 51, 68, 91, 160, 61, 92, 26, 174, 195, 15, 135, 70, 244, 151, 121, 3, 86, 168, 61, 162, 212, 95, 89, 182, 174, 207, 122, 30, 244, 157, 207, 198, 187, 5, 129, 58, 4, 143, 133, 199, 249, 28, 49, 89, 220, 253, 9, 250, 176, 192, 228, 168, 62, 146, 43, 249, 124, 233, 126, 7, 38, 28, 98, 151, 223, 75, 148, 116, 243, 33, 217, 48, 219, 29, 157, 53, 80, 12, 23, 245, 96, 55, 153, 47, 33, 63, 84, 231, 77, 229, 226, 104, 90, 247, 220, 116, 33, 109, 244, 165, 254, 137, 139, 217, 152, 246, 104, 101, 160, 69, 138, 129, 194, 151, 93, 203, 105, 204, 28, 224, 201, 199, 197, 148, 174, 97, 11, 84, 124, 208, 162, 249, 246, 129, 247, 146, 159, 12, 225, 5, 32, 101, 80, 181, 222, 29, 237, 7, 44, 89, 191, 159, 121, 137, 229, 51, 164, 57, 187, 132, 246, 200, 27, 163, 229, 127, 198, 211, 0, 95, 180, 205, 99, 48, 75, 79, 212, 198, 212, 157, 30, 17, 206, 202, 104, 74, 112, 86, 41, 57, 74, 82, 199, 27, 61, 61, 63, 64, 227, 6, 124, 226, 237, 61, 253, 51, 27, 179, 202, 2, 232, 221, 250, 26, 94, 42, 61, 94, 18, 52, 23, 185, 121, 16, 246, 142, 99, 57, 15, 129, 26, 161, 62, 235, 191, 135, 194, 200, 59, 169, 10, 238, 23, 189, 235, 199, 74, 236, 72, 39, 169]
加密后数据长度：640
解密后数据：[32, 32, 32, 32, 84, 104, 101, 32, 69, 86, 80, 32, 105, 110, 116, 101, 114, 102, 97, 99, 101, 32, 115, 117, 112, 112, 111, 114, 116, 115, 32, 116, 104, 101, 32, 97, 98, 105, 108, 105, 116, 121, 32, 116, 111, 32, 112, 101, 114, 102, 111, 114, 109, 32, 97, 117, 116, 104, 101, 110, 116, 105, 99, 97, 116, 101, 100, 32, 101, 110, 99, 114, 121, 112, 116, 105, 111, 110, 32, 97, 110, 100, 32, 100, 101, 99, 114, 121, 112, 116, 105, 111, 110, 44, 32, 10, 32, 32, 32, 32, 97, 115, 32, 119, 101, 108, 108, 32, 97, 115, 32, 116, 104, 101, 32, 111, 112, 116, 105, 111, 110, 32, 116, 111, 32, 97, 116, 116, 97, 99, 104, 32, 117, 110, 101, 110, 99, 114, 121, 112, 116, 101, 100, 44, 32, 97, 115, 115, 111, 99, 105, 97, 116, 101, 100, 32, 100, 97, 116, 97, 32, 116, 111, 32, 116, 104, 101, 32, 109, 101, 115, 115, 97, 103, 101, 46, 32, 10, 32, 32, 32, 32, 83, 117, 99, 104, 32, 65, 117, 116, 104, 101, 110, 116, 105, 99, 97, 116, 101, 100, 45, 69, 110, 99, 114, 121, 112, 116, 105, 111, 110, 32, 119, 105, 116, 104, 32, 65, 115, 115, 111, 99, 105, 97, 116, 101, 100, 45, 68, 97, 116, 97, 32, 40, 65, 69, 65, 68, 41, 32, 115, 99, 104, 101, 109, 101, 115, 32, 112, 114, 111, 118, 105, 100, 101, 32, 99, 111, 110, 102, 105, 100, 101, 110, 116, 105, 97, 108, 105, 116, 121, 32, 98, 121, 32, 101, 110, 99, 114, 121, 112, 116, 105, 110, 103, 32, 116, 104, 101, 32, 100, 97, 116, 97, 44, 32, 10, 32, 32, 32, 32, 97, 110, 100, 32, 97, 108, 115, 111, 32, 112, 114, 111, 118, 105, 100, 101, 32, 97, 117, 116, 104, 101, 110, 116, 105, 99, 105, 116, 121, 32, 97, 115, 115, 117, 114, 97, 110, 99, 101, 115, 32, 98, 121, 32, 99, 114, 101, 97, 116, 105, 110, 103, 32, 97, 32, 77, 65, 67, 32, 116, 97, 103, 32, 111, 118, 101, 114, 32, 116, 104, 101, 32, 101, 110, 99, 114, 121, 112, 116, 101, 100, 32, 100, 97, 116, 97, 46, 32, 10, 32, 32, 32, 32, 84, 104, 101, 32, 77, 65, 67, 32, 116, 97, 103, 32, 119, 105, 108, 108, 32, 101, 110, 115, 117, 114, 101, 32, 116, 104, 101, 32, 100, 97, 116, 97, 32, 105, 115, 32, 110, 111, 116, 32, 97, 99, 99, 105, 100, 101, 110, 116, 97, 108, 108, 121, 32, 97, 108, 116, 101, 114, 101, 100, 32, 111, 114, 32, 109, 97, 108, 105, 99, 105, 111, 117, 115, 108, 121, 32, 116, 97, 109, 112, 101, 114, 101, 100, 32, 100, 117, 114, 105, 110, 103, 32, 116, 114, 97, 110, 115, 109, 105, 115, 115, 105, 111, 110, 32, 97, 110, 100, 32, 115, 116, 111, 114, 97, 103, 101, 46, 10, 32, 32, 32, 32]
```


#### RSA 签名验证

```
from crypto4cj import rsacj.*
from crypto4cj import digestcj.*

main() {    
    let pri: Array<UInt8> =[
        48, 130, 2, 92, 2, 1, 0, 2, 129, 129, 0, 218, 135, 227, 194, 105, 61, 238, 229, 
        234, 42, 72, 144, 42, 250, 38, 137, 107, 132, 38, 111, 123, 19, 214, 35, 166, 15,
        82, 1, 93, 178, 157, 20, 189, 227, 165, 125, 207, 4, 88, 78, 162, 244, 165, 174,
        58, 66, 104, 218, 114, 253, 109, 148, 22, 91, 169, 128, 236, 149, 176, 92, 33, 
        156, 139, 135, 246, 245, 97, 102, 202, 77, 105, 31, 122, 116, 225, 208, 37, 178,
        3, 43, 37, 205, 18, 13, 100, 8, 174, 108, 7, 41, 199, 229, 147, 13, 178, 196, 
        8, 65, 106, 10, 183, 90, 244, 251, 220, 186, 169, 120, 28, 24, 246, 110, 142, 
        105, 46, 98, 32, 17, 129, 145, 210, 65, 249, 227, 33, 2, 27, 185, 2, 1, 3, 2, 
        129, 129, 0, 145, 175, 237, 44, 70, 41, 73, 238, 156, 28, 48, 96, 28, 166, 196,
        91, 157, 2, 196, 74, 82, 13, 57, 109, 25, 95, 140, 0, 233, 33, 190, 13, 211, 
        237, 24, 254, 138, 2, 229, 137, 193, 248, 110, 116, 38, 214, 240, 145, 161, 254, 
        73, 13, 100, 61, 27, 171, 72, 99, 202, 232, 22, 104, 93, 4, 19, 180, 157, 18, 
        228, 155, 153, 225, 246, 60, 235, 75, 187, 2, 2, 255, 115, 128, 28, 79, 78, 97, 
        199, 118, 59, 147, 156, 179, 156, 247, 100, 58, 113, 150, 54, 241, 47, 87, 167, 
        234, 125, 167, 98, 196, 209, 93, 194, 226, 158, 219, 159, 154, 222, 102, 166, 
        15, 188, 165, 153, 231, 45, 45, 87, 163, 2, 65, 0, 245, 208, 73, 78, 10, 130, 
        179, 5, 235, 9, 16, 72, 29, 166, 20, 75, 47, 253, 159, 231, 159, 246, 28, 211, 
        225, 230, 35, 170, 47, 140, 56, 61, 32, 74, 122, 254, 129, 73, 180, 45, 166, 
        58, 224, 146, 11, 234, 172, 64, 116, 30, 137, 139, 220, 147, 150, 131, 11, 55, 
        129, 90, 133, 8, 122, 127, 2, 65, 0, 227, 150, 44, 124, 104, 225, 79, 70, 158, 
        16, 112, 150, 111, 136, 234, 96, 200, 143, 71, 174, 206, 127, 230, 102, 203, 
        230, 57, 45, 248, 14, 100, 47, 61, 149, 156, 162, 111, 13, 196, 238, 122, 4, 
        180, 190, 214, 33, 165, 218, 44, 1, 53, 109, 245, 227, 241, 247, 44, 18, 17, 
        173, 216, 53, 157, 199, 2, 65, 0, 163, 224, 48, 222, 177, 172, 119, 89, 71, 
        91, 96, 48, 19, 196, 13, 135, 117, 83, 191, 239, 191, 249, 104, 141, 65, 68, 
        23, 198, 202, 93, 122, 211, 106, 220, 81, 255, 0, 219, 205, 115, 196, 39, 64, 
        97, 93, 71, 29, 128, 77, 105, 177, 7, 232, 98, 100, 87, 92, 207, 171, 145, 174, 
        5, 166, 255, 2, 65, 0, 151, 185, 114, 253, 155, 64, 223, 132, 105, 96, 75, 14, 
        245, 5, 241, 149, 219, 10, 47, 201, 222, 255, 238, 239, 50, 153, 123, 115, 250, 
        180, 66, 202, 41, 14, 104, 108, 74, 9, 45, 244, 81, 88, 120, 127, 57, 107, 195, 
        230, 200, 0, 206, 73, 78, 151, 246, 164, 200, 12, 11, 201, 58, 206, 105, 47, 2, 
        64, 32, 24, 155, 16, 110, 103, 52, 8, 123, 44, 18, 132, 54, 25, 9, 146, 15, 185, 
        184, 118, 107, 124, 196, 24, 212, 51, 32, 166, 34, 207, 174, 172, 186, 221, 2, 
        120, 97, 18, 178, 75, 8, 195, 250, 60, 252, 152, 100, 136, 131, 145, 157, 197, 
        50, 152, 241, 65, 93, 124, 235, 239, 241, 122, 91, 114]

    let pub: Array<UInt8> = [
        48, 129, 135, 2, 129, 129, 0, 218, 135, 227, 194, 105, 61, 238, 229, 234,
        42, 72, 144, 42, 250, 38, 137, 107, 132, 38, 111, 123, 19, 214, 35, 166, 
        15, 82, 1, 93, 178, 157, 20, 189, 227, 165, 125, 207, 4, 88, 78, 162, 244,
        165, 174, 58, 66, 104, 218, 114, 253, 109, 148, 22, 91, 169, 128, 236, 149, 
        176, 92, 33, 156, 139, 135, 246, 245, 97, 102, 202, 77, 105, 31, 122, 116, 
        225, 208, 37, 178, 3, 43, 37, 205, 18, 13, 100, 8, 174, 108, 7, 41, 199, 
        229, 147, 13, 178, 196, 8, 65, 106, 10, 183, 90, 244, 251, 220, 186, 169,
        120, 28, 24, 246, 110, 142, 105, 46, 98, 32, 17, 129, 145, 210, 65, 249, 
        227, 33, 2, 27, 185, 2, 1, 3
    ]
    var prik: RSAPrivateKey = RSA.setPrivateKey(pri)
    var pubk: RSAPublicKey = RSA.setPublicKey(pub)
    let datas: Array<UInt8> = "1.2.0:08:00:27:2c:88:08".toArray()
    let ret: Array<UInt8> = Digest.digest(DigestType.sha224, datas)
    let sigRet: Array<UInt8> = RSA.sign(DigestType.sha224, ret, prik)
    RSA.verify(DigestType.sha224, ret, sigRet, pubk)
    return 0
}
```

运行结果如下：

```
0
```


## 8 ECC 

- 支持 SM2 国密算法
- 支持 ECDSA 椭圆曲线签名算法
- 支持 ECDH 椭圆曲线密钥交换算法

### 8.1 enum CurvesId

提供 82 种椭圆曲线

```
public enum CurvesId <: ToString {
    | NID_secp112r1
    | NID_secp112r2
    | NID_secp128r1
    | NID_secp128r2
    | NID_secp160k1
    | NID_secp160r1
    | NID_secp160r2
    | NID_secp192k1
    | NID_secp224k1
    | NID_secp224r1
    | NID_secp256k1
    | NID_secp384r1
    | NID_secp521r1
    /* X9.62 curves */
    | NID_X9_62_prime192v1
    | NID_X9_62_prime192v2
    | NID_X9_62_prime192v3
    | NID_X9_62_prime239v1
    | NID_X9_62_prime239v2
    | NID_X9_62_prime239v3
    | NID_X9_62_prime256v1
    /* characteristic two field curves */
    /* NIST/SECG curves */
    | NID_sect113r1
    | NID_sect113r2
    | NID_sect131r1
    | NID_sect131r2
    | NID_sect163k1
    | NID_sect163r1
    | NID_sect163r2
    | NID_sect193r1
    | NID_sect193r2
    | NID_sect233k1
    | NID_sect233r1
    | NID_sect239k1
    | NID_sect283k1
    | NID_sect283r1
    | NID_sect409k1
    | NID_sect409r1
    | NID_sect571k1
    | NID_sect571r1
    /* X9.62 curves */
    | NID_X9_62_c2pnb163v1
    | NID_X9_62_c2pnb163v2
    | NID_X9_62_c2pnb163v3
    | NID_X9_62_c2pnb176v1
    | NID_X9_62_c2tnb191v1
    | NID_X9_62_c2tnb191v2
    | NID_X9_62_c2tnb191v3
    | NID_X9_62_c2pnb208w1
    | NID_X9_62_c2tnb239v1
    | NID_X9_62_c2tnb239v2
    | NID_X9_62_c2tnb239v3
    | NID_X9_62_c2pnb272w1
    | NID_X9_62_c2pnb304w1
    | NID_X9_62_c2tnb359v1
    | NID_X9_62_c2pnb368w1
    | NID_X9_62_c2tnb431r1
    /*
     * the WAP/WTLS curves [unlike SECG, spec has its own OIDs for curves
     * from X9.62]
     */
    | NID_wap_wsg_idm_ecid_wtls1
    | NID_wap_wsg_idm_ecid_wtls3
    | NID_wap_wsg_idm_ecid_wtls4
    | NID_wap_wsg_idm_ecid_wtls5
    | NID_wap_wsg_idm_ecid_wtls6
    | NID_wap_wsg_idm_ecid_wtls7
    | NID_wap_wsg_idm_ecid_wtls8
    | NID_wap_wsg_idm_ecid_wtls9
    | NID_wap_wsg_idm_ecid_wtls10
    | NID_wap_wsg_idm_ecid_wtls11
    | NID_wap_wsg_idm_ecid_wtls12
    /* IPSec curves */
    | NID_ipsec3
    | NID_ipsec4
    /* brainpool curves */
    | NID_brainpoolP160r1
    | NID_brainpoolP160t1
    | NID_brainpoolP192r1
    | NID_brainpoolP192t1
    | NID_brainpoolP224r1
    | NID_brainpoolP224t1
    | NID_brainpoolP256r1
    | NID_brainpoolP256t1
    | NID_brainpoolP320r1
    | NID_brainpoolP320t1
    | NID_brainpoolP384r1
    | NID_brainpoolP384t1
    | NID_brainpoolP512r1
    | NID_brainpoolP512t1
    /* SM2 curve */
    | NID_sm2
    | NID_undef

    /*
     * 获取椭圆曲线 ID 值
     *
     * 返回值 Int32
     */
    public func getCurveId(): Int32 
    
    /*
     * 椭圆曲线字符串形式
     *
     * 返回值 String
     */
    public func toString(): String 
}
```

### 8.2 EC 

- 根据椭圆曲线生成密钥
- 根据公私钥 der 生成密钥
- 读取公私钥文件生成密钥
- 签名验证
- 加解密
- 交换密钥

```
public class EC {

    /*
     * 根据椭圆曲线 ID 生成私钥
     *
     * 参数 curveId - 椭圆曲线 id 值
     * 返回值 ECPrivateKey - 私钥
     */
    public static func generateKey(curveId: CurvesId): ECPrivateKey

    /*
     * 根据私钥 der 设置私钥
     *  - 此私钥包含公私钥以及内置参数
     *
     * 参数 key - 数组形式的私钥
     * 返回值 ECPrivateKey - 私钥
     */
    public static func setPrivateKeyDER(key: Array<UInt8>): ECPrivateKey

    /*
     * 根据公钥 der 设置公钥
     *  - 此公钥仅包含公钥
     *
     * 参数 curveId - 椭圆曲线 id 值
     * 参数 key - 数组形式的公钥
     * 返回值 ECPublicKey - 公钥
     */
    public static func setPublicKeyDER(curveId: CurvesId, key: Array<UInt8>): ECPublicKey

    /*
     * 读取私钥文件
     *  - 此私钥包含公私钥以及内置参数
     *
     * 参数 f - 私钥文件路径
     * 参数 password - 可选参数：私钥文件密码
     * 返回值 ECPrivateKey - 私钥
     */
    public static func readPriKeyfromFile(f: String, password!: String = ""): ECPrivateKey

    /*
     * 读取公钥文件
     *  - 此公钥仅包含公钥
     *
     * 参数 f - 公钥文件路径
     * 返回值 ECPublicKey - 公钥
     */
    public static func readPubKeyfromFile(f: String): ECPublicKey

    /*
     * ECDSA 私钥签名
     *
     * 参数 data - 待签名的摘要数据
     * 参数 key - 私钥
     * 返回值 Array<UInt8> - 签名后值
     */
    public static func sign(data: Array<UInt8>, key: ECPrivateKey): Array<UInt8>

    /*
     * ECDSA 公钥验签
     *
     * 参数 data - 待签名的摘要数据
     * 参数 sigRet - 签名后的数据
     * 参数 key - 公钥
     * 返回值 Unit - 签名成功返回 Unit 
     *              失败报错: ECDSA verify error
     */
    public static func verify(data: Array<UInt8>, sigRet: Array<UInt8>, key: ECPublicKey): Unit

    /*
     * SM2 加密（此加密仅支持 NID_sm2）
     *
     * 参数 data - 待加密数据
     * 参数 key - 公钥
     * 返回值 Array<UInt8> - 加密后值
     */
    public static func encrypt(data: Array<UInt8>, key: ECPublicKey): Array<UInt8>
    
    /*
     * SM2 解密（此解密仅支持 NID_sm2）
     *
     * 参数 data - 待解密数据
     * 参数 key - 私钥
     * 返回值 Array<UInt8> - 解密后值
     */
    public static func decrypt(data: Array<UInt8>, key: ECPrivateKey): Array<UInt8>

    /*
     * ECDH 密钥交换
     *
     * 参数 privateKey - A方私钥（B方私钥）
     * 参数 publicKey - B方公钥（A方公钥）
     * 返回值 Array<UInt8> - 交换后密钥
     */
    public static func dhComputeKey(privateKey: ECPrivateKey, publicKey: ECPublicKey): Array<UInt8>
}
```

### 8.3 ECPrivateKey

ECC 私钥包含公私钥及内置参数

```
public class ECPrivateKey {

    /*
     * 获取私钥密钥长度
     *
     * 返回值 Int32 - 密钥长度
     */
    public func getSize(): Int32

    /*
     * 获取私钥 der（包含公私钥及参数）
     *
     * 返回值 Array<UInt8> - 私钥
     */
    public func getPrivateKeyDER(): Array<UInt8>
    
    /*
     * 获取公钥 der
     *
     * 返回值 Array<UInt8> - 公钥
     */
    public func getPublicKeyDER(): Array<UInt8>

    /*
     * 获取私钥（仅包含私钥）
     *
     * 返回值 Array<UInt8> - 私钥
     */
    public func getPrivateKey(): Array<UInt8>

    /*
     * 获取公钥
     *
     * 返回值 Array<UInt8> - 公钥
     */
    public func getPublicKey(): Array<UInt8>
    
    /*
     * 获取椭圆曲线公钥坐标值
     *
     * 返回值 (Array<UInt8>, Array<UInt8>, Array<UInt8>) - 公钥 X Y Z 值
     */
    public func getCurveXYZ(): (Array<UInt8>, Array<UInt8>, Array<UInt8>)

    /*
     * 获取椭圆曲线参数范围，曲线参数值
     *
     * 返回值 (Array<UInt8>, Array<UInt8>, Array<UInt8>) - 公钥 P A B 值
     */
    public func getCurvePAB(): (Array<UInt8>, Array<UInt8>, Array<UInt8>)

    /*
     * 将私钥写入文件
     *
     * 参数 f - 文件路径
     * 参数 enc - 文件加密方式 
     * - desEde3Cfb64 desEde3Cfb1  desEde3Cfb8 desEde3Ofb desEde3Cbc desEdeCbc desEdeOfb desEdeCfb64
     * 参数 password - 文件加密密码
     * 返回值 Unit
     */
    public func writePriKeyToFile(f: String, enc!: CIPHER = CIPHER(0), password!: String = ""): Unit

    /*
     * 将公钥写入文件
     *
     * 参数 f - 文件路径
     * 返回值 Unit
     */
    public func writePubKeyToFile(f: String): Unit

    /*
     * 获取椭圆曲线名
     *
     * 返回值 CurvesId
     */
    public func getCurveName(): CurvesId

}
```

### 8.4 ECPublicKey

```
public class ECPublicKey {

    /*
     * 获取公钥长度
     *
     * 返回值 Int32
     */
    public func getSize(): Int32

    /*
     * 将公钥写入文件
     *
     * 返回值 f - 文件路径
     * 返回值 Unit
     */
    public func writePubKeyToFile(f: String): Unit

    /*
     * 获取公钥 der 
     *
     * 返回值 Array<UInt8>
     */
    public func getPublicKeyDER(): Array<UInt8>

    /*
     * 获取椭圆曲线公钥坐标值
     *
     * 返回值 (Array<UInt8>, Array<UInt8>, Array<UInt8>) - 公钥 X Y Z 值
     */
    public func getCurveXYZ(): (Array<UInt8>, Array<UInt8>, Array<UInt8>)

    /*
     * 获取公钥
     *
     * 返回值 Array<UInt8> - 公钥
     */
    public func getPublicKey(): Array<UInt8>

    /*
     * 获取椭圆曲线名
     *
     * 返回值 CurvesId
     */
    public func getCurveName(): CurvesId
}
```

### 8.5 示例

#### SM2 加解密

```
from crypto4cj import eccj.*

main() {   
    var ecpri: ECPrivateKey = EC.generateKey(CurvesId.NID_sm2)
    let ecpubder: Array<UInt8> = ecpri.getPublicKeyDER()
    let ecpub: ECPublicKey = EC.setPublicKeyDER(CurvesId.NID_sm2, ecpubder)

    let data: Array<UInt8> = "hello world nihao cangjie".toArray()
    println("data: ${data}")

    let encrypt: Array<UInt8> = EC.encrypt(data, ecpub)
    println(": ${encrypt}")

    let decrypt: Array<UInt8> = EC.decrypt(encrypt, ecpri)
    println("decrypt: ${decrypt}")

    if(data == decrypt) {
        println("解密成功！")
    }

    return 0
}
```
运行结果如下：

```cangjie
data: [104, 101, 108, 108, 111, 32, 119, 111, 114, 108, 100, 32, 110, 105, 104, 97, 111, 32, 99, 97, 110, 103, 106, 105, 101]
加密后数据: [48, 129, 129, 2, 32, 118, 218, 55, 121, 35, 31, 206, 12, 147, 57, 53, 48, 162, 46, 24, 243, 98, 166, 35, 240, 240, 58, 138, 172, 156, 201, 18, 222, 245, 153, 7, 174, 2, 32, 48, 162, 238, 195, 90, 166, 127, 76, 108, 232, 166, 254, 89, 110, 244, 38, 158, 143, 18, 101, 225, 61, 191, 253, 177, 10, 23, 123, 129, 232, 106, 242, 4, 32, 109, 109, 173, 116, 173, 76, 48, 207, 161, 218, 53, 198, 205, 225, 31, 177, 243, 136, 54, 88, 195, 97, 239, 182, 48, 57, 103, 135, 78, 102, 44, 102, 4, 25, 33, 104, 199, 147, 161, 247, 120, 2, 75, 42, 205, 125, 115, 35, 222, 82, 119, 99, 203, 163, 247, 188, 198, 52, 139, 0, 0]
解密后数据: [104, 101, 108, 108, 111, 32, 119, 111, 114, 108, 100, 32, 110, 105, 104, 97, 111, 32, 99, 97, 110, 103, 106, 105, 101]
解密成功！
```

#### ECDSA

```cangjie
from crypto4cj import eccj.*
from crypto4cj import digestcj.*

main() {    
    let rs: Array<UInt8> = [48, 119, 2, 1, 1, 4, 32, 47, 34, 136, 184, 2, 4, 84, 145, 114, 176, 159, 220, 130, 227, 228, 119, 250, 214, 149, 60, 177, 111, 74, 183, 149, 73, 30, 55, 147, 144, 169, 29, 160, 10, 6, 8, 42, 129, 28, 207, 85, 1, 130, 45, 161, 68, 3, 66, 0, 4, 151, 1, 176, 187, 1, 18, 218, 105, 56, 62, 24, 58, 51, 23, 162, 95, 93, 193, 14, 135, 1, 135, 214, 154, 226, 248, 253, 209, 13, 13, 154, 30, 151, 134, 40, 180, 69, 162, 125, 20, 1, 38, 232, 231, 235, 192, 36, 191, 182, 119, 121, 99, 128, 196, 162, 33, 51, 207, 142, 108, 69, 224, 148, 18]
    let us: Array<UInt8> = [4, 151, 1, 176, 187, 1, 18, 218, 105, 56, 62, 24, 58, 51, 23, 162, 95, 93, 193, 14, 135, 1, 135, 214, 154, 226, 248, 253, 209, 13, 13, 154, 30, 151, 134, 40, 180, 69, 162, 125, 20, 1, 38, 232, 231, 235, 192, 36, 191, 182, 119, 121, 99, 128, 196, 162, 33, 51, 207, 142, 108, 69, 224, 148, 18]

    let ecprib: ECPrivateKey = EC.setPrivateKeyDER(rs)
    let ecpub: ECPublicKey = EC.setPublicKeyDER(CurvesId.NID_sm2, us)
    
    let datas: Array<UInt8> =  Digest.digest(DigestType.sha1, "1.2.0:08:00:27:2c:88:08".toArray())
    let sigRet: Array<UInt8> = EC.sign(datas, ecprib)
    println("签名后数据：${sigRet}")
    EC.verify(datas, sigRet, ecpub)
    return 0
}
```
运行结果如下：

```cangjie
签名后数据：[48, 68, 2, 32, 94, 36, 183, 150, 205, 162, 158, 33, 199, 105, 188, 251, 61, 215, 112, 97, 188, 92, 241, 194, 57, 0, 191, 93, 231, 64, 159, 6, 243, 37, 77, 75, 2, 32, 90, 111, 65, 96, 150, 102, 1, 143, 183, 193, 95, 26, 82, 242, 128, 95, 78, 142, 207, 0, 35, 124, 185, 69, 80, 155, 26, 212, 15, 27, 166, 54]
```

#### ECDH

```cangjie
from crypto4cj import eccj.*
main() {    
    let rs1: Array<UInt8> = [48, 119, 2, 1, 1, 4, 32, 47, 34, 136, 184, 2, 4, 84, 145, 114, 176, 159, 220, 130, 227, 228, 119, 250, 214, 149, 60, 177, 111, 74, 183, 149, 73, 30, 55, 147, 144, 169, 29, 160, 10, 6, 8, 42, 129, 28, 207, 85, 1, 130, 45, 161, 68, 3, 66, 0, 4, 151, 1, 176, 187, 1, 18, 218, 105, 56, 62, 24, 58, 51, 23, 162, 95, 93, 193, 14, 135, 1, 135, 214, 154, 226, 248, 253, 209, 13, 13, 154, 30, 151, 134, 40, 180, 69, 162, 125, 20, 1, 38, 232, 231, 235, 192, 36, 191, 182, 119, 121, 99, 128, 196, 162, 33, 51, 207, 142, 108, 69, 224, 148, 18]
    let us1: Array<UInt8> = [4, 151, 1, 176, 187, 1, 18, 218, 105, 56, 62, 24, 58, 51, 23, 162, 95, 93, 193, 14, 135, 1, 135, 214, 154, 226, 248, 253, 209, 13, 13, 154, 30, 151, 134, 40, 180, 69, 162, 125, 20, 1, 38, 232, 231, 235, 192, 36, 191, 182, 119, 121, 99, 128, 196, 162, 33, 51, 207, 142, 108, 69, 224, 148, 18]
    let ecpri1: ECPrivateKey = EC.setPrivateKeyDER(rs1)
    let ecpub1: ECPublicKey = EC.setPublicKeyDER(CurvesId.NID_sm2, us1)
    
    let rs2: Array<UInt8> =  [48, 119, 2, 1, 1, 4, 32, 222, 16, 175, 14, 133, 224, 218, 80, 47, 165, 180, 179, 203, 30, 58, 47, 40, 116, 156, 240, 111, 119, 125, 127, 80, 221, 127, 173, 2, 105, 232, 14, 160, 10, 6, 8, 42, 129, 28, 207, 85, 1, 130, 45, 161, 68, 3, 66, 0, 4, 207, 103, 44, 129, 216, 79, 3, 166, 96, 237, 253, 62, 134, 117, 83, 88, 164, 179, 14, 204, 63, 88, 250, 250, 43, 185, 144, 107, 21, 81, 9, 6, 250, 3, 255, 38, 130, 166, 126, 186, 92, 90, 176, 203, 31, 192, 231, 221, 153, 208, 3, 66, 173, 76, 200, 191, 55, 86, 185, 184, 191, 162, 98, 25]
    let us2: Array<UInt8> = [4, 207, 103, 44, 129, 216, 79, 3, 166, 96, 237, 253, 62, 134, 117, 83, 88, 164, 179, 14, 204, 63, 88, 250, 250, 43, 185, 144, 107, 21, 81, 9, 6, 250, 3, 255, 38, 130, 166, 126, 186, 92, 90, 176, 203, 31, 192, 231, 221, 153, 208, 3, 66, 173, 76, 200, 191, 55, 86, 185, 184, 191, 162, 98, 25]
    let ecpri2: ECPrivateKey = EC.setPrivateKeyDER(rs2)
    let ecpub2: ECPublicKey = EC.setPublicKeyDER(CurvesId.NID_sm2, us2)
    
    let dhkey1: Array<UInt8> = EC.dhComputeKey(ecpri1, ecpub2)
    let dhkey2: Array<UInt8> = EC.dhComputeKey(ecpri2, ecpub1)
    println("dhkey1：${dhkey1}")
    println("dhkey2：${dhkey2}")

    return 0
}
```
运行结果如下：

```cangjie
dhkey1：[176, 206, 118, 73, 21, 118, 19, 97, 211, 87, 42, 145, 119, 90, 47, 194, 23, 248, 140, 133, 139, 163, 69, 78, 49, 61, 190, 49, 188, 218, 145, 78]
dhkey2：[176, 206, 118, 73, 21, 118, 19, 97, 211, 87, 42, 145, 119, 90, 47, 194, 23, 248, 140, 133, 139, 163, 69, 78, 49, 61, 190, 49, 188, 218, 145, 78]
```

## 9 pbkdf2 

使用 PBKDF2 算法利用口令生成指定长度的密钥

### 9.1 public func pbkdf2HmacSha1

```
/*
 * 使用 pbkdf2 Sha1 算法生成指定长度的密钥
 *
 * 参数 pass - 用于生成密钥的口令 
 * 参数 salt - 用于生成密钥的盐值，建议 8 字节以上
 * 参数 iter - 迭代次数，建议 1000 以上
 * 参数 keyLen - 输出的密钥长度
 *
 * 返回值 Array<UInt8> - 密钥
 */
public func pbkdf2HmacSha1(pass: Array<UInt8>, salt: Array<UInt8>, iter: Int32, keyLen: Int32): Array<UInt8>
```

### 9.2 public func pbkdf2Hmac

```
/*
 * 使用 pbkdf2 指定摘要算法生成指定长度的密钥
 *
 * 参数 pass - 用于生成密钥的口令 
 * 参数 salt - 用于生成密钥的盐值，建议 8 字节以上
 * 参数 iter - 迭代次数，建议 1000 以上
 * 参数 digest - 摘要算法（除 shake128、shake256、whirlpool、md4、mdNull）
 * 参数 keyLen - 输出的密钥长度
 *
 * 返回值 Array<UInt8> - 密钥
 */
public func pbkdf2Hmac(pass: Array<UInt8>, salt: Array<UInt8>, iter: Int32, digest: DigestType, keyLen: Int32): Array<UInt8>
```

## 10 其他接口

```
/*
 * 将 数组转为 bits 位的二维数组
 *
 * 参数 arr - 需要转换数组
 * 参数 bits - 位
 * 返回值 ArrayList<Array<UInt8>> - 转换后的数组
 */
public func arrayTo2Array(arr: Array<UInt8>, bits: Int64): ArrayList<Array<UInt8>>

/*
 * cryptocj  错误处理
 */
public class CryptoException <: Exception {
    /*
     * 无参构造
     */
    public init()

    /*
     * 构造函数
     *
     * 参数 messages - 报错信息
     */
    public init(messages: String)
}

```