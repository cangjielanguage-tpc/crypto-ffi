//3rd_party_lib:crypto-ffi/build/crypto_ffi

import secodeFuzz.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.ArrayList
import crypto_ffi.rsacj.*

// 原 fuzz 目标 RSA(input) 使用的 init(d: UInt64) 在当前 API 中为包内可见，
// 对外不可达。等价目标: 用 fuzz 输入派生字节流, 经 RSA.setPublicKey 触发
// d2i_RSAPublicKey 公钥解析路径 (非法 DER 抛异常被捕获)。
func nextFuzz64(state: UInt64): UInt64 {
    var x = state
    x = x ^ (x << 13)
    x = x ^ (x >> 7)
    x = x ^ (x << 17)
    return x
}

func call_fuzz(input:UInt64){
    try{
        var st = input ^ 0x7B7B7B7B7B7B7B7B
        let len: Int64 = Int64(st % 120) + 8
        let bytes = Array<UInt8>(len, repeat: 0)
        for (i in 0..len) {
            st = nextFuzz64(st)
            bytes[i] = UInt8(Int64(st & 0xFF))
        }
        RSA.setPublicKey(bytes)
    }catch(e:Exception){}
    return
}

func unboundTest():Unit{
    var case_name = unsafe { LibC.mallocCString("fuzz_RSA_01.RSA") }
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
