//3rd_party_lib:crypto-ffi/build/crypto_ffi

import secodeFuzz.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.ArrayList
import crypto_ffi.eccj.*

// 原 fuzz 目标 EC_KEY(input) 在 ecc 重构 (a5279ad) 中已移除。
// 等价目标: 用 fuzz 输入派生变长字节流, 经 EC.setPrivateKeyDER 触发
// d2i_ECPrivateKey 私钥解析路径 (非法 DER 抛异常被捕获)。
func nextFuzz64(state: UInt64): UInt64 {
    var x = state
    x = x ^ (x << 13)
    x = x ^ (x >> 7)
    x = x ^ (x << 17)
    return x
}

func call_fuzz(input:UInt64){
    try{
        var st = input ^ 0x5A5A5A5A5A5A5A5A
        let len: Int64 = Int64(st % 160) + 8
        let bytes = Array<UInt8>(len, repeat: 0)
        for (i in 0..len) {
            st = nextFuzz64(st)
            bytes[i] = UInt8(Int64(st & 0xFF))
        }
        EC.setPrivateKeyDER(bytes)
    }catch(e:Exception){}
    return
}

func unboundTest():Unit{
    var case_name = unsafe { LibC.mallocCString("fuzz_EC_02.EC_KEY") }
    unsafe{
        // 根据 call_fuzz的入参类型，选择fuzz方法，例如DF_FUZZ_Int64。其他方法见secodeFuzz.cj。其中100000为定义测试次数。其他参数可不变
        DT_FUZZ_UInt64(0,100000,case_name,0,call_fuzz)
        LibC.free(case_name)
    }
}

main(){
    unboundTest()
    return
}
