//3rd_party_lib:crypto-ffi/build/crypto_ffi

import secodeFuzz.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.ArrayList
import crypto_ffi.md5cj.*

func call_fuzz(input:String){
    let md5=MD5CTX()
    try{
        md5Update(md5,input.toArray())
    }catch(e:Exception){}
    return
}

func unboundTest():Unit{
    var case_name = unsafe { LibC.mallocCString("fuzz_MD5CTX_01.md5Update") }
    unsafe{
        // 根据 call_fuzz的入参类型，选择fuzz方法，例如DF_FUZZ_Int64。其他方法见secodeFuzz.cj。其中100000为定义测试次数。其他参数可不变
        DT_FUZZ_String(0,100000,case_name,0,call_fuzz)
        LibC.free(case_name)
    }
}

main(){
    unboundTest()
    return
}