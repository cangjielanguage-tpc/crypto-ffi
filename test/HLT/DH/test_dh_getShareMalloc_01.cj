//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import dhcj.*
from std import os.posix.*
from cryptocj import utils.*
from std import collection.*

@Test
public class DHTest01{
    @TestCase
    public func test_getShareMalloc_01():Unit{
         var dh01=dhNew()
         dhGenerateParameters(dh01,Int32(800),DHGENERATOR.DH_GENERATOR_2)
         dhGenerateKey(dh01)
         var sm01=SHAREMALLOC(dh01)
         var act=Array<UInt8>(100,item:UInt8(0))
         @Assert(sm01.getShareMalloc(),act)
    }
}