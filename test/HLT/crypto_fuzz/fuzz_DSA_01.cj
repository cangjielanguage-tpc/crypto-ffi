//3rd_party_lib:crypto-ffi/build/crypto_ffi

import secodeFuzz.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.ArrayList
import crypto_ffi.dsacj.*

// 原 fuzz 目标 DSA(input) 使用的 init(d: UInt64) 在当前 API 中为包内可见，
// 对外不可达。等价目标: 用 fuzz 输入派生"签名"字节串, 经 dsaVerify 对空参数
// DSA 触发 DSA_verify 校验路径 (校验失败抛异常被捕获)。
func nextFuzz64(state: UInt64): UInt64 {
    var x = state
    x = x ^ (x << 13)
    x = x ^ (x >> 7)
    x = x ^ (x << 17)
    return x
}

func call_fuzz(input:UInt64){
    try{
        let dsa = dsaNew()
        var st = input ^ 0x9D9D9D9D9D9D9D9D
        let sigLen: Int64 = Int64(st % 64) + 1
        let sigBytes = Array<UInt8>(sigLen, repeat: 0)
        for (i in 0..sigLen) {
            st = nextFuzz64(st)
            sigBytes[i] = UInt8(Int64(st & 0xFF))
        }
        let sigStr = unsafe { String.fromUtf8Unchecked(sigBytes) }
        let sig = unsafe { LibC.mallocCString(sigStr) }
        try{
            let dgst = Array<UInt8>(20, repeat: 0x41)
            dsaVerify(DsaTypeId.NID_sha1, dgst, SINSTR(sig, Int32(sigLen)), dsa)
        } finally {
            unsafe { LibC.free(sig) }
        }
    }catch(e:Exception){}
    return
}

func unboundTest():Unit{
    var case_name = unsafe { LibC.mallocCString("fuzz_DSA_01.DSA") }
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
