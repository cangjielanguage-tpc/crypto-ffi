//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import aescj.*
from cryptocj import utils.*

from encoding import base64.*
from std import collection.*
from std import unicode.*


    // 要加密的密码
    let password_0: Array<UInt8> = "".toUtf8Array() // 0位 字符串 密码
    let password_1: Array<UInt8> = "a".toUtf8Array() // 1位 字符串 密码
    let password_8: Array<UInt8> = "1234abcd".toUtf8Array() // 8位 字符串 密码
    let password_15: Array<UInt8> = "hsdoncugaeloiea".toUtf8Array() // 15位 字符串 密码
    let password_16: Array<UInt8> = "12345678abcdefgh".toUtf8Array() // 16位 字符串 密码
    let password_17: Array<UInt8> = "12345678abcdefgh0".toUtf8Array() // 17位 字符串 密码
    let password_32: Array<UInt8> = "12345678abcdefgh12345678abcdefgh".toUtf8Array() // 32位 字符串 密码

    let password_zh_6: Array<UInt8> = "中文".toUtf8Array() // 6位 中文 密码
    let password_zh_12: Array<UInt8> = "中文字符".toUtf8Array() // 12位 中文 密码
    let password_zh_24: Array<UInt8> = "中文字符中文字符".toUtf8Array() // 24位 中文 密码
    let password_zh_48: Array<UInt8> = "中文字符中文字符中文字符中文字符".toUtf8Array() // 18位 中文 密码

    let password_char_8: Array<UInt8> = "\"\"\n\t,./;".toUtf8Array() // 8位 特殊符号 密码
    let password_charA_8: Array<UInt8> = "+-*/!@#$".toUtf8Array() // 8位 特殊符号 密码
    let password_charB_8: Array<UInt8> = "\"\"\n\t,./;".toUtf8Array() // 8位 特殊符号 密码
    let password_charC_8: Array<UInt8> = "        ".toUtf8Array() // 8位 特殊符号 密码
    let password_charD_8: Array<UInt8> = "%^&*(){}".toUtf8Array() // 8位 特殊符号 密码
    let password_charE_8: Array<UInt8> = "'[]'\\<>?".toUtf8Array() // 8位 特殊符号 密码

    let password_char_16: Array<UInt8> = "+-*/!@#$%^&*(){}".toUtf8Array() // 16位 特殊符号 密码
    let password_charA_16: Array<UInt8> = "+-*/!@#$%^&*(){}".toUtf8Array() // 16位 特殊符号 密码
    let password_charB_16: Array<UInt8> = "\"\"\n\t,./;'[]'\\<>?".toUtf8Array() // 16位 特殊符号 密码
    let password_charC_16: Array<UInt8> = "                ".toUtf8Array() // 16位 特殊符号 密码

    let password_char_32: Array<UInt8> = "+-*/!@#$%^&*(){}\"\"\n\t,./;'[]'\\<>?".toUtf8Array() // 32位 特殊符号 密码
    let password_charA_32: Array<UInt8> = "+-*/!@#$%^&*(){}\"\"\n\t,./;'[]'\\<>?".toUtf8Array() // 32位 特殊符号 密码
    let password_charB_32: Array<UInt8> = "                                ".toUtf8Array() // 32位 特殊符号 密码
    let password_charC_32: Array<UInt8> = "".toUtf8Array() // 32位 特殊符号 密码

    // 自定义密钥(不直接使用,需要调用设置方法处理)
    let userKey: Array<UInt8> = "1234567812345678".toUtf8Array() // 8位正常密钥

    let userKeyA: Array<UInt8> = "87654321".toUtf8Array() // 8位正常密钥
    let userKeyB: Array<UInt8> = "abcdefgh".toUtf8Array() // 8位正常密钥
    let userKeyC: Array<UInt8> = "hgfedcba".toUtf8Array() // 8位正常密钥

    // 接收生成的加解密用的密钥
    var key: AESKEY = AESKEY() // 单次密钥
    var keyA: AESKEY = AESKEY() // 单次密钥,用于验证反复加解密
    var keyB: AESKEY = AESKEY() // 单次密钥,用于验证反复加解密
    var keyC: AESKEY = AESKEY() // 单次密钥,用于验证反复加解密

    var encryptionKey: AESKEY = AESKEY() // 接收加密密钥
    var decryptionKey: AESKEY = AESKEY() // 接收解密密钥
    var encryptionKeyA: AESKEY = AESKEY() // 接收加密密钥,用于验证反复加解密
    var decryptionKeyA: AESKEY = AESKEY() // 接收解密密钥,用于验证反复加解密
    var encryptionKeyB: AESKEY = AESKEY() // 接收加密密钥,用于验证反复加解密
    var decryptionKeyB: AESKEY = AESKEY() // 接收解密密钥,用于验证反复加解密
    var encryptionKeyC: AESKEY = AESKEY() // 接收加密密钥,用于验证反复加解密
    var decryptionKeyC: AESKEY = AESKEY() // 接收解密密钥,用于验证反复加解密

    // 偏移量
    var offset_8: Array<UInt8> = "12345678".toUtf8Array() // 8位 字符串 偏移量
    var offsetA_8: Array<UInt8> = "87654321".toUtf8Array() // 8位 字符串 偏移量
    var offsetB_8: Array<UInt8> = "ancdefgh".toUtf8Array() // 8位 字符串 偏移量
    var offset_15: Array<UInt8> = "abcdefghijklmno".toUtf8Array() // 15位 字符串 偏移量
    var offset_16: Array<UInt8> = "abcdefghijklmn12".toUtf8Array() // 16位 字符串 偏移量
    var offset_16_0: Array<UInt8> = "0000000000000000".toUtf8Array() // 16位 字符串 偏移量
    var offset_32: Array<UInt8> = "123456789abcdefg987654321hijklmn".toUtf8Array() // 32位 字符串 偏移量
    var offset_64: Array<UInt8> = "123456789abcdefg987654321hijklmn123456789abcdefg987654321hijklmn".toUtf8Array() // 32位 字符串 偏移量
    var offset_128: Array<UInt8> = "123456789abcdefg987654321hijklmn123456789abcdefg987654321hijklmn123456789abcdefg987654321hijklmn123456789abcdefg987654321hijklmn".toUtf8Array() // 32位 字符串 偏移量

    var offset_zh_6: Array<UInt8> = "中文".toUtf8Array() // 6位 中文 密码
    var offset_zh_12: Array<UInt8> = "中文字符".toUtf8Array() // 12位 中文 密码
    var offset_zh_24: Array<UInt8> = "中文字符中文字符".toUtf8Array() // 24位 中文 密码
    var offset_zh_48: Array<UInt8> = "中文字符中文字符中文字符中文字符".toUtf8Array() // 18位 中文 密码

    var offset_charA_8: Array<UInt8> = "        ".toUtf8Array() // 8位 特殊符号 偏移量
    var offset_charB_8: Array<UInt8> = "+-*/!@#$".toUtf8Array() // 8位 特殊符号 偏移量
    var offset_charC_8: Array<UInt8> = "%^&*(){}".toUtf8Array() // 8位 特殊符号 偏移量
    var offset_charD_8: Array<UInt8> = ",./;'[]'".toUtf8Array() // 8位 特殊符号 偏移量
    var offset_charE_8: Array<UInt8> = "- = \"<>?".toUtf8Array() // 8位 特殊符号 偏移量
    var offset_charA_16: Array<UInt8> = "+-*//!@#$%^&*(){}".toUtf8Array() // 16位 特殊符号 偏移量
    var offset_charB_16: Array<UInt8> = "\"\"/n/t,./;'[]'".toUtf8Array() // 16位 特殊符号 偏移量
    var offset_char_32: Array<UInt8> = "+-*/!@#$%^&*(){}\"\"/n/t,./;'[]'".toUtf8Array() // 32位 特殊符号 偏移量

    var offset_0: Array<UInt8> = "".toUtf8Array() // 0位 偏移量
@Test
public class CommonClass {
}