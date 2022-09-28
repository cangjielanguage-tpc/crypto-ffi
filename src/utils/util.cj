/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 *
 * This is a utils 
 */

package utils

from std import collection.*
from encoding import hex.*

public func arrayTo2Array(arr: Array<UInt8>, bits: Int64): ArrayList<Array<UInt8>> {
    var arrlist: ArrayList<UInt8> = ArrayList<UInt8>(arr.size)
    arrlist.appendAll(arr)
    var newArr: ArrayList<Array<UInt8>> = ArrayList<Array<UInt8>>()
    var i: Int64 = 0
    var n = arrlist.size % bits
    
    if(n > 0) {
        var a = ArrayList<UInt8>((bits - n), { item => 0 })
        arrlist.appendAll(a)
    }
    var inside: Array<UInt8> = arrlist.toArray()
    for(j in 0..inside.size) {
        if(i == inside.size) {
            return newArr
        }
        newArr.append(inside.slice(i, bits))        
        i = i + bits  
    }

    return newArr
}

/*
 * The class is Crypto exception handling
 * @since 0.32.5
 */
public class CryptoException <: Exception {
    private var messages: String = ""
    public init() {
        super()
    }
    public init(messages: String) {
        super(messages)
        this.messages = messages
    }
    public func getMessage(): String {
        return messages
    }
    public override func toString(): String {
        return "CryptoException: ${messages}"
    }
}

