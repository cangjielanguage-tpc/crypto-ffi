//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import eccj.*
from std import os.posix.*
from cryptocj import utils.*
from std import collection.*

@Test
public class ECCTest01{
    @TestCase
    public func test_getSinMalloc_01():Unit{
         var sm01=SIN_MALLOC(Int32(10))
         var exp01=Array<UInt8>(Int64(10), item: 0)
         @Assert(sm01.getSinMalloc(),exp01)
    }
    @TestCase
    public func test_SIN_MALLOC_02():Unit{
         var flag=1
         try{
             var sm01=SIN_MALLOC(Int32(-10))
             var exp01=Array<UInt8>(Int64(-10), item: 0)
             @Assert(sm01.getSinMalloc(),exp01)
         }catch(e:NegativeArraySizeException){
             flag=0
         }
          @Assert(flag,0)
    }
}