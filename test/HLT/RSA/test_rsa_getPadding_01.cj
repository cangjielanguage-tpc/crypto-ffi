//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import rsacj.*
from std import os.posix.*
from cryptocj import utils.*
from std import collection.*

@Test
public class RSATest01{
    @TestCase
    public func test_getPadding_01():Unit{
         var pad001=PADDING.RSA_PKCS1_PADDING
         var pad002=PADDING.RSA_NO_PADDING
         var pad003=PADDING.RSA_X931_PADDING
         @Assert(pad001.getPadding(),Int32(1))
         @Assert(pad002.getPadding(),Int32(3))
         @Assert(pad003.getPadding(),Int32(5))

    }
}