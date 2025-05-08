//3rd_party_lib:crypto-ffi/build/crypto_ffi

import std.unittest.*
import std.unittest.testmacro.*
import crypto_ffi.dhcj.*
import std.process.*
import crypto_ffi.utils.*
import std.collection.*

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