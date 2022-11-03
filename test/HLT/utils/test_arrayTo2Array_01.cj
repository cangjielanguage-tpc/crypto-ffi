//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
from cryptocj import rc2cj.*
from cryptocj import utils.*
from encoding import hex.*
from std import math.*

@Test
public class TestAes{
//******************public func arrayTo2Array(arr: Array<UInt8>, bits: Int64): ArrayList<Array<UInt8>>*******************     
    //arr.size==0
    @TestCase
    public func testArrayTo2Array01():Unit{
       var arr01=Array<UInt8>()
       var bits=10
       var res=arrayTo2Array(arr01,bits)
       var res_exp=ArrayList<Array<UInt8>>()
       @Assert(res,res_exp)
    }  
    //arr.size==bits
    @TestCase
    public func testArrayTo2Array02():Unit{
       var arr01=Array<UInt8>([1,2,3,4,4,4,4,4,4,4])
       var bits=10
       var res=arrayTo2Array(arr01,bits)
       var res_exp=ArrayList<Array<UInt8>>([[1,2,3,4,4,4,4,4,4,4]])
       @Assert(res,res_exp)
    }  
    //arr.size<bits
    @TestCase
    public func testArrayTo2Array03():Unit{
       var arr01=Array<UInt8>([1,2,3,4,4,4,4,4,4,4])
       var bits=20
       var res=arrayTo2Array(arr01,bits)
       var res_exp=ArrayList<Array<UInt8>>([[1,2,3,4,4,4,4,4,4,4,0,0,0,0,0,0,0,0,0,0]])
       @Assert(res,res_exp)
    }  
    //arr.size>bits
    @TestCase
    public func testArrayTo2Array04():Unit{
       var arr01=Array<UInt8>([1,2,3,4,4,4,4,4,4,4])
       var bits=7
       var res=arrayTo2Array(arr01,bits)
       var res_exp=ArrayList<Array<UInt8>>([[1, 2, 3, 4, 4, 4, 4], [4, 4, 4, 0, 0, 0, 0]])
       @Assert(res,res_exp)
    } 
    //bits=0
    @TestCase
    public func testArrayTo2Array05():Unit{
       var arr01=Array<UInt8>([1,2,3,4,4,4,4,4,4,4])
       var bits=0
       try{
           var res=arrayTo2Array(arr01,bits)
       }catch(e:ArithmeticException){
           @Assert(e.toString(),"ArithmeticException: Divided by zero !")
       }       
    }
    //bits=-1
    @TestCase
    public func testArrayTo2Array06():Unit{
       var arr01=Array<UInt8>([1,2,3,4,4,4,4,4,4,4])
       var bits=-2
       var flag=1
       try{
           var res=arrayTo2Array(arr01,bits)
       }catch(e:IndexOutOfBoundsException){
           if(e.toString().contains("The size of Array is ${arr01.size}, start is 0, length is ${bits}")){
               flag=0
           }
       }
       @Assert(flag,0)
    }
    //bits为Int64最大值，内存溢出,非bug
    @Skip
    @TestCase
    public func testArrayTo2Array07():Unit{
       var arr01=Array<UInt8>([1,2,3,4,4,4,4,4,4,4])
       var bits=Int64.Max
       var res=arrayTo2Array(arr01,bits)
       var res_exp_arr=Array<UInt8>(Int64(Int32.Max),item:0)
       for (i in 0..arr01.size){
           res_exp_arr[i]=arr01[i]
       }
       var res_exp=ArrayList<Array<UInt8>>([res_exp_arr])
       @Assert(res,res_exp)    
    }                                                         
}