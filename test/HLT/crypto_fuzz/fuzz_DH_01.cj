//3rd_party_lib:crypto-ffi/build/crypto_ffi

import secodeFuzz.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.ArrayList
import crypto_ffi.dhcj.*
import crypto_ffi.bignumcj.*

// 原 fuzz 目标 DH(input) 使用的 init(d: UInt64) 在当前 API 中为包内可见，
// 对外不可达。等价目标: 用 fuzz 输入派生 P/Q/G 参数并经 dnSetPQG + dhCheck
// 触发 DH_check 参数校验路径 (非法参数抛异常被捕获)。
func nextFuzz64(state: UInt64): UInt64 {
    var x = state
    x = x ^ (x << 13)
    x = x ^ (x >> 7)
    x = x ^ (x << 17)
    return x
}

func call_fuzz(input:UInt64){
    let dh = dhNew()
    let p = bnNew()
    let q = bnNew()
    let g = bnNew()
    try{
        var st = input ^ 0xD3D3D3D3D3D3D3D3
        bnSetWord(p, st | 1)                     // 任意奇数 P
        st = nextFuzz64(st)
        bnSetWord(q, (st | 1) & 0xFFFFFFFF)
        st = nextFuzz64(st)
        bnSetWord(g, (st & 0xFF) + 2)            // generator 2..257
        dnSetPQG(dh, p, q, g)
        dhCheck(dh)
    }catch(e:Exception){}
    return
}

func unboundTest():Unit{
    var case_name = unsafe { LibC.mallocCString("fuzz_DH_01.DH") }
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
