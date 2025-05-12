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
    public func test_getShareMalloc_01():Unit{
         var dh01=dhNew()
         dhGenerateParameters(dh01,Int32(800),DHGENERATOR.DH_GENERATOR_2)
         dhGenerateKey(dh01)
         var sm01=SHAREMALLOC(dh01)
         var act=Array<UInt8>(100,repeat:UInt8(0))
         @Assert(sm01.getShareMalloc(),act)
    }
}