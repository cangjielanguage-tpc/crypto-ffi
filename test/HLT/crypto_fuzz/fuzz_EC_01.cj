//3rd_party_lib:crypto-ffi/build/crypto_ffi

import secodeFuzz.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.ArrayList
import crypto_ffi.eccj.*

func call_fuzz(input:UInt64){
    try{
        EC_GROUP(input)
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