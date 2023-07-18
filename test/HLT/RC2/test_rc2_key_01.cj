//3rd_party_lib:crypto4cj/build/crypto4cj
//dependence:commonRC2.cj
from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
from crypto4cj import rc2cj.*
from crypto4cj import utils.*
from encoding import hex.*
from encoding import base64.*
from std import math.*
@Test
public class TestSetRc2Key{
    var key="88888888"
    var bits:Int32=8
    var rc201=RC2KEY()
    //初始化参数
    public override func beforeEach(): Unit{
        key="88888888"
        bits=8
        rc201=RC2KEY()
    }
    //正向流程:data.size=128,bits=1024
    @TestCase
    public func test_setRC2Key_01():Unit{
        key="34fsdfsdf34fsdfsdf34fsdfsdf34fsdfsdf34fsdfsdf34fsdfsdf34fsdfsdf34fsdfsdf34fsdfsdf34fsdfsdf34fsdfsdf34fsdfsdf34fsdfsdf34fsdfsdf12"
        bits=1024
        setRC2Key(rc201,key,bits)
    }
    //重复设置RC2密钥
    @TestCase
    public func test_setRC2Key_02():Unit{
        setRC2Key(rc201,key,bits)
        setRC2Key(rc201,key,bits)
    }
    //data.size=1,bits=8
    @TestCase
    public func test_setRC2Key_03():Unit{
        key="a"
        bits=8
        setRC2Key(rc201,key,bits)
    }
    //bits不是key.size*8
    @TestCase
    public func test_setRC2Key_04():Unit{
        var bits:Int32=Int32(key.size)+1
        setRC2Key(rc201,key,bits)
    }
    //data.size=0,bits=0
    @TestCase
    public func test_setRC2Key_05():Unit{
        key=""
        bits=0
        var exceptionFlag=1
        try{
            setRC2Key(rc201,key,bits)
        }catch(e:CryptoException){
            if(e.toString().contains("The key cannot be empty")){
                 exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //bits<0
    @TestCase
    public func test_setRC2Key_06():Unit{
        var bits:Int32=-1
        setRC2Key(rc201,key,bits)
    }
    //bits=0
    @TestCase
    public func test_setRC2Key_07():Unit{
        var bits:Int32=0
        setRC2Key(rc201,key,bits)
    }
    //bits=Int32.Min
    @TestCase
    public func test_setRC2Key_08():Unit{
        var bits:Int32=Int32.Min
        setRC2Key(rc201,key,bits)
    }
    //bits=Int32.Max
    @TestCase
    public func test_setRC2Key_09():Unit{
        var bits:Int32=Int32.Max
        setRC2Key(rc201,key,bits)
    }
}