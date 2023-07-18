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
    public func test_getNum_01():Unit{
         var CId01=DHGENERATOR.DH_GENERATOR_2
         var CId02=DHGENERATOR.DH_GENERATOR_3
         var CId03=DHGENERATOR.DH_GENERATOR_5
         @Assert(CId01.getNum(),Int32(2))
         @Assert(CId02.getNum(),Int32(3))
         @Assert(CId03.getNum(),Int32(5))
    }
}