//3rd_party_lib:crypto-ffi/build/crypto_ffi

import secodeFuzz.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.ArrayList
import crypto_ffi.eccj.*

// 原 fuzz 目标 EC_POINT(input) 在 ecc 重构 (a5279ad) 中已移除。
// 等价目标: 用 fuzz 输入构造不同点格式 (02/03/04 前缀) 的公钥字节流,
// 经 EC.setPublicKeyDER 触发 o2i_ECPublicKey 点解析路径。
func nextFuzz64(state: UInt64): UInt64 {
    var x = state
    x = x ^ (x << 13)
    x = x ^ (x >> 7)
    x = x ^ (x << 17)
    return x
}

func call_fuzz(input:UInt64){
    try{
        var st = input ^ 0xC3C3C3C3C3C3C3C3
        let bytes = Array<UInt8>(65, repeat: 0)
        // 点格式字节在 02(压缩)/03(压缩)/04(非压缩) 间轮换
        let fmt = UInt8(Int64(st % 3))
        bytes[0] = if (fmt == 0) { 2 } else if (fmt == 1) { 3 } else { 4 }
        for (i in 1..65) {
            st = nextFuzz64(st)
            bytes[i] = UInt8(Int64(st & 0xFF))
        }
        EC.setPublicKeyDER(CurvesId.NID_sm2, bytes)
    }catch(e:Exception){}
    return
}

func unboundTest():Unit{
    var case_name = unsafe { LibC.mallocCString("fuzz_EC_03.EC_POINT") }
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
