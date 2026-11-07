/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2024. All rights reserved.
 */

package crypto_ffi.rsacj

import crypto_ffi.utils.*
import std.collection.ArrayList
import std.sync.*

foreign func BIO_new(`type`: UInt64): UInt64

foreign func BIO_s_mem(): UInt64

foreign func BIO_new_mem_buf(buf: CPointer<UInt8>, len: Int32): UInt64

foreign func BIO_new_file(filename: CString, mode: CString): UInt64

foreign func BIO_read(b: UInt64, data: CPointer<UInt8>, dlen: Int32): Int32

foreign func BIO_free_all(a: UInt64): Unit

public class BIO {
    /* Atomically hold the underlying BIO pointer.
     *
     * free() and the GC finalizer (~init) may run concurrently on different
     * threads (finalizers run on the GC helper thread). A plain field write
     * in free() is not guaranteed to be visible to the finalizer, which can
     * make the finalizer release an already-freed pointer and crash with
     * SIGSEGV inside BIO_free/BIO_free_all (observed on Linux CI in the
     * gc-helper thread). swap() atomically takes the pointer, so exactly one
     * party releases it, and every later release sees 0 and does nothing. */
    var bio: AtomicUInt64

    public init() {
        let m: UInt64 = unsafe { BIO_s_mem() }
        let b: UInt64 = unsafe { BIO_new(m) }
        if (b == 0) {
            throw CryptoException("Bio malloc failed")
        }
        this.bio = AtomicUInt64(b)
    }

    init(b: UInt64) {
        this.bio = AtomicUInt64(b)
    }

    public func getBio(): UInt64 {
        return this.bio.load()
    }

    public func free(): Unit {
        let p = this.bio.swap(0)
        if (p != 0) {
            unsafe { BIO_free_all(p) }
        }
    }

    ~init() {
        let p = this.bio.swap(0)
        if (p != 0) {
            unsafe { BIO_free_all(p) }
        }
    }
    /*
     * Write data from buf to BIO
     *
     * @param buf - data
     * @return BIO
     */
    static func newMemBuf(buf: Array<UInt8>): BIO {
        let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(buf) }
        let bio: UInt64 = unsafe { BIO_new_mem_buf(p.pointer, Int32(buf.size)) }
        unsafe { releaseArrayRawData(p) }
        BIO(bio)
    }
    /*
     * Write data from file to BIO
     *
     * @param filename - file path
     * @param mode
     * @return BIO
     */
    public static func newFile(filename: String, mode: String): BIO {
        let file: CString = unsafe {LibC.mallocCString(filename) }
        let m: CString = unsafe { LibC.mallocCString(mode) }
        let ret: UInt64 = unsafe { BIO_new_file(file, m) }
        unsafe {
            LibC.free(file)
            LibC.free(m)
        }
        BIO(ret)
    }

    /*
     * Reading data from BIO
     *
     * @return Array<UInt8>
     */
    public func read(): Array<UInt8> {
        let output: Array<UInt8> = Array<UInt8>(1024*1024, repeat: 0)
        let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(output) }
        let ret: Int32 = unsafe { BIO_read(this.bio.load(), p.pointer, Int32(output.size)) }
        var res: ArrayList<UInt8> = ArrayList<UInt8>(Int64(ret))
        for(i in 0..Int64(ret)) {
            let item: UInt8 = unsafe { p.pointer.read(i) }
            res.add(item)
        }
        if(ret <= 0) {
            throw CryptoException("Bio read error")
        }
        unsafe { releaseArrayRawData(p) }
        return res.toArray()
    }
}
