//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import dsacj.*
from std import os.posix.*
from crypto4cj import utils.*
from std import collection.*

@Test
public class DSATest02{
    @TestCase
    public func test_getFlen_01():Unit{
         var DId01=DsaTypeId.NID_md5
         var DId02=DsaTypeId.NID_sha1
         var DId03=DsaTypeId.NID_sha256
         var DId04=DsaTypeId.NID_sha384
         var DId05=DsaTypeId.NID_sha512
         var DId06=DsaTypeId.NID_md5_sha1
         var DId07=DsaTypeId.NULL
         @Assert(DId01.getNum(),Int32(4))
         @Assert(DId02.getNum(),Int32(64))
         @Assert(DId03.getNum(),Int32(672))
         @Assert(DId04.getNum(),Int32(673))
         @Assert(DId05.getNum(),Int32(674))
         @Assert(DId06.getNum(),Int32(114))
         @Assert(DId07.getNum(),Int32(0))
    }
}