//3rd_party_lib:crypto-ffi/build/crypto_ffi

import secodeFuzz.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.ArrayList
import crypto_ffi.eccj.*

// 原 fuzz 目标 SINSTR(cs,input) 误引 dsacj 类型 (本文件 import 的是 eccj 包)。
// 等价目标: 用 Int32 fuzz 输入派生变长公钥字节流 (长度与内容均受输入控制,
// 覆盖截断/超长等边界), 经 EC.setPublicKeyDER 触发 o2i_ECPublicKey 解析路径。
func nextFuzz64(state: UInt64): UInt64 {
    var x = state
    x = x ^ (x << 13)
    x = x ^ (x >> 7)
    x = x ^ (x << 17)
    return x
}

func call_fuzz(input:Int32){
    try{
        var st = UInt64(Int64(input) & 0xFFFFFFFF) ^ 0xE4E4E4E4E4E4E4E4
        let len: Int64 = Int64(st % 96) + 1
        let bytes = Array<UInt8>(len, repeat: 0)
        for (i in 0..len) {
            st = nextFuzz64(st)
            bytes[i] = UInt8(Int64(st & 0xFF))
        }
        EC.setPublicKeyDER(CurvesId.NID_sm2, bytes)
    }catch(e:Exception){}
    return
}

func unboundTest():Unit{
    var case_name = unsafe { LibC.mallocCString("fuzz_EC_04.SINSTR") }
    unsafe{
        // 根据 call_fuzz的入参类型，选择fuzz方法，例如DF_FUZZ_Int64。其他方法见secodeFuzz.cj。其中100000为定义测试次数。其他参数可不变
        DT_FUZZ_Int32(0,100000,case_name,0,call_fuzz)
        LibC.free(case_name)
    }
}

main(){
    unboundTest()
    return
}
