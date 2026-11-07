//3rd_party_lib:crypto-ffi/build/crypto_ffi

import secodeFuzz.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.ArrayList
import crypto_ffi.eccj.*

// 原 fuzz 目标 EC_GROUP(input) 在 ecc 重构 (a5279ad) 中已移除。
// 等价目标: 用 fuzz 输入派生公钥字节流, 经 EC.setPublicKeyDER 触发
// EC_KEY_new_by_curve_name + o2i_ECPublicKey (组创建 + 点解析路径)。
func nextFuzz64(state: UInt64): UInt64 {
    var x = state
    x = x ^ (x << 13)
    x = x ^ (x >> 7)
    x = x ^ (x << 17)
    return x
}

func call_fuzz(input:UInt64){
    try{
        var st = input ^ 0xA5A5A5A5A5A5A5A5
        let bytes = Array<UInt8>(65, repeat: 0)
        bytes[0] = 4  // uncompressed point
        for (i in 1..65) {
            st = nextFuzz64(st)
            bytes[i] = UInt8(Int64(st & 0xFF))
        }
        EC.setPublicKeyDER(CurvesId.NID_sm2, bytes)
    }catch(e:Exception){}
    return
}

func unboundTest():Unit{
    var case_name = unsafe { LibC.mallocCString("fuzz_EC_01.EC_GROUP") }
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
