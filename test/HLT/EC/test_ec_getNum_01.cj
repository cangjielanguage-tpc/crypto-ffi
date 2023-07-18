//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import eccj.*
from std import os.posix.*
from crypto4cj import utils.*
from std import collection.*

@Test
public class ECCTest01{
    @TestCase
    public func test_getNum_01():Unit{
         var CId01=CurvesId.NID_secp112r1
         var CId02=CurvesId.NID_secp112r2
         var CId03=CurvesId.NID_secp128r1
         var CId04=CurvesId.NID_secp128r2
         var CId05=CurvesId.NID_secp160k1
         var CId06=CurvesId.NID_secp160r1
         var CId07=CurvesId.NID_secp160r2
         var CId08=CurvesId.NID_secp192k1
         var CId09=CurvesId.NID_secp224k1
         var CId10=CurvesId.NID_secp224r1
         var CId11=CurvesId.NID_secp256k1
         var CId12=CurvesId.NID_secp384r1
         var CId13=CurvesId.NID_secp521r1
         @Assert(CId01.getNum(),Int32(704))
         @Assert(CId02.getNum(),Int32(705))
         @Assert(CId03.getNum(),Int32(706))
         @Assert(CId04.getNum(),Int32(707))
         @Assert(CId05.getNum(),Int32(708))
         @Assert(CId06.getNum(),Int32(709))
         @Assert(CId07.getNum(),Int32(710))
         @Assert(CId08.getNum(),Int32(711))
         @Assert(CId09.getNum(),Int32(712))
         @Assert(CId10.getNum(),Int32(713))
         @Assert(CId11.getNum(),Int32(714))
         @Assert(CId12.getNum(),Int32(715))
         @Assert(CId13.getNum(),Int32(716))
    }

    @TestCase
    public func test_getNum_02():Unit{
         var CId01=CurvesId.NID_sect113r1
         var CId02=CurvesId.NID_sect113r2
         var CId03=CurvesId.NID_sect131r1
         var CId04=CurvesId.NID_sect131r2
         var CId05=CurvesId.NID_sect163k1
         var CId06=CurvesId.NID_sect163r1
         var CId07=CurvesId.NID_sect163r2
         var CId08=CurvesId.NID_sect193r1
         var CId09=CurvesId.NID_sect193r2
         var CId10=CurvesId.NID_sect233k1
         var CId11=CurvesId.NID_sect233r1
         var CId12=CurvesId.NID_sect239k1
         var CId13=CurvesId.NID_sect283k1
         var CId14=CurvesId.NID_sect283r1
         var CId15=CurvesId.NID_sect409k1
         var CId16=CurvesId.NID_sect409r1
         var CId17=CurvesId.NID_sect571k1
         var CId18=CurvesId.NID_sect571r1
         @Assert(CId01.getNum(),Int32(717))
         @Assert(CId02.getNum(),Int32(718))
         @Assert(CId03.getNum(),Int32(719))
         @Assert(CId04.getNum(),Int32(720))
         @Assert(CId05.getNum(),Int32(721))
         @Assert(CId06.getNum(),Int32(722))
         @Assert(CId07.getNum(),Int32(723))
         @Assert(CId08.getNum(),Int32(724))
         @Assert(CId09.getNum(),Int32(725))
         @Assert(CId10.getNum(),Int32(726))
         @Assert(CId11.getNum(),Int32(727))
         @Assert(CId12.getNum(),Int32(728))
         @Assert(CId13.getNum(),Int32(729))
         @Assert(CId14.getNum(),Int32(730))
         @Assert(CId15.getNum(),Int32(731))
         @Assert(CId16.getNum(),Int32(732))
         @Assert(CId17.getNum(),Int32(733))
         @Assert(CId18.getNum(),Int32(734))
    }
    @TestCase
    public func test_getNum_03():Unit{
         var CId01=CurvesId.NID_wap_wsg_idm_ecid_wtls1
         var CId02=CurvesId.NID_wap_wsg_idm_ecid_wtls3
         var CId03=CurvesId.NID_wap_wsg_idm_ecid_wtls4
         var CId04=CurvesId.NID_wap_wsg_idm_ecid_wtls5
         var CId05=CurvesId.NID_wap_wsg_idm_ecid_wtls6
         var CId06=CurvesId.NID_wap_wsg_idm_ecid_wtls7
         var CId07=CurvesId.NID_wap_wsg_idm_ecid_wtls8
         var CId08=CurvesId.NID_wap_wsg_idm_ecid_wtls9
         var CId09=CurvesId.NID_wap_wsg_idm_ecid_wtls10
         var CId10=CurvesId.NID_wap_wsg_idm_ecid_wtls11
         var CId11=CurvesId.NID_wap_wsg_idm_ecid_wtls12
         @Assert(CId01.getNum(),Int32(735))
         @Assert(CId02.getNum(),Int32(736))
         @Assert(CId03.getNum(),Int32(737))
         @Assert(CId04.getNum(),Int32(738))
         @Assert(CId05.getNum(),Int32(739))
         @Assert(CId06.getNum(),Int32(740))
         @Assert(CId07.getNum(),Int32(741))
         @Assert(CId08.getNum(),Int32(742))
         @Assert(CId09.getNum(),Int32(743))
         @Assert(CId10.getNum(),Int32(744))
         @Assert(CId11.getNum(),Int32(745))
    }
    @TestCase
    public func test_getNum_04():Unit{
         var CId01=CurvesId.NID_X9_62_prime192v1
         var CId02=CurvesId.NID_X9_62_prime192v2
         var CId03=CurvesId.NID_X9_62_prime192v3
         var CId04=CurvesId.NID_X9_62_prime239v1
         var CId05=CurvesId.NID_X9_62_prime239v2
         var CId06=CurvesId.NID_X9_62_prime239v3
         var CId07=CurvesId.NID_X9_62_prime256v1
         @Assert(CId01.getNum(),Int32(409))
         @Assert(CId02.getNum(),Int32(410))
         @Assert(CId03.getNum(),Int32(411))
         @Assert(CId04.getNum(),Int32(412))
         @Assert(CId05.getNum(),Int32(413))
         @Assert(CId06.getNum(),Int32(414))
         @Assert(CId07.getNum(),Int32(415))
    }
    @TestCase
    public func test_getNum_05():Unit{
         var CId01=CurvesId.NID_X9_62_c2pnb163v1
         var CId02=CurvesId.NID_X9_62_c2pnb163v2
         var CId03=CurvesId.NID_X9_62_c2pnb163v3
         var CId04=CurvesId.NID_X9_62_c2pnb176v1
         var CId05=CurvesId.NID_X9_62_c2tnb191v1
         var CId06=CurvesId.NID_X9_62_c2tnb191v2
         var CId07=CurvesId.NID_X9_62_c2tnb191v3
         var CId08=CurvesId.NID_X9_62_c2pnb208w1
         var CId09=CurvesId.NID_X9_62_c2tnb239v1
         var CId10=CurvesId.NID_X9_62_c2tnb239v2
         var CId11=CurvesId.NID_X9_62_c2tnb239v3
         var CId12=CurvesId.NID_X9_62_c2pnb272w1
         var CId13=CurvesId.NID_X9_62_c2pnb304w1
         var CId14=CurvesId.NID_X9_62_c2tnb359v1
         var CId15=CurvesId.NID_X9_62_c2pnb368w1
         var CId16=CurvesId.NID_X9_62_c2tnb431r1
         @Assert(CId01.getNum(),Int32(684))
         @Assert(CId02.getNum(),Int32(685))
         @Assert(CId03.getNum(),Int32(686))
         @Assert(CId04.getNum(),Int32(687))
         @Assert(CId05.getNum(),Int32(688))
         @Assert(CId06.getNum(),Int32(689))
         @Assert(CId07.getNum(),Int32(690))
         @Assert(CId08.getNum(),Int32(693))
         @Assert(CId09.getNum(),Int32(694))
         @Assert(CId10.getNum(),Int32(695))
         @Assert(CId11.getNum(),Int32(696))
         @Assert(CId12.getNum(),Int32(699))
         @Assert(CId13.getNum(),Int32(700))
         @Assert(CId14.getNum(),Int32(701))
         @Assert(CId15.getNum(),Int32(702))
         @Assert(CId16.getNum(),Int32(703))
    }
    @TestCase
    public func test_getNum_06():Unit{
         var CId01=CurvesId.NID_ipsec3
         var CId02=CurvesId.NID_ipsec4
         @Assert(CId01.getNum(),Int32(749))
         @Assert(CId02.getNum(),Int32(750))
    }
    @TestCase
    public func test_getNum_07():Unit{
         var CId01=CurvesId.NID_brainpoolP160r1
         var CId02=CurvesId.NID_brainpoolP160t1
         var CId03=CurvesId.NID_brainpoolP192r1
         var CId04=CurvesId.NID_brainpoolP192t1
         var CId05=CurvesId.NID_brainpoolP224r1
         var CId06=CurvesId.NID_brainpoolP224t1
         var CId07=CurvesId.NID_brainpoolP256r1
         var CId08=CurvesId.NID_brainpoolP256t1
         var CId09=CurvesId.NID_brainpoolP320r1
         var CId10=CurvesId.NID_brainpoolP320t1
         var CId11=CurvesId.NID_brainpoolP384r1
         var CId12=CurvesId.NID_brainpoolP384t1
         var CId13=CurvesId.NID_brainpoolP512r1
         var CId14=CurvesId.NID_brainpoolP512t1
         @Assert(CId01.getNum(),Int32(921))
         @Assert(CId02.getNum(),Int32(922))
         @Assert(CId03.getNum(),Int32(923))
         @Assert(CId04.getNum(),Int32(924))
         @Assert(CId05.getNum(),Int32(925))
         @Assert(CId06.getNum(),Int32(926))
         @Assert(CId07.getNum(),Int32(927))
         @Assert(CId08.getNum(),Int32(928))
         @Assert(CId09.getNum(),Int32(929))
         @Assert(CId10.getNum(),Int32(930))
         @Assert(CId11.getNum(),Int32(931))
         @Assert(CId12.getNum(),Int32(932))
         @Assert(CId13.getNum(),Int32(933))
         @Assert(CId14.getNum(),Int32(934))
    }
    @TestCase
    public func test_getNum_08():Unit{
         var CId01=CurvesId.NID_sm2
         @Assert(CId01.getNum(),Int32(1172))
    }
}