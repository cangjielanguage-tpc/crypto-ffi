//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import dhcj.*
from std import os.posix.*
from crypto4cj import utils.*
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