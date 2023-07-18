//3rd_party_lib:crypto4cj/build/crypto4cj

import secodeFuzz.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.ArrayList
from crypto4cj import rc2cj.*

func call_fuzz(input:Int32){
    let rc201=RC2KEY()
    let keys="hello".toUtf8Array()
    try{
        rc2SetKey(rc201,keys,input)
    }catch(e:Exception){}
    return
}

func unboundTest():Unit{
    var case_name = unsafe { LibC.mallocCString("fuzz_RC2_01.rc2SetKey") }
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