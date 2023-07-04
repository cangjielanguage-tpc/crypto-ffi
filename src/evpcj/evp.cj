package evpcj

from std import collection.*

let EVP_PADDING_PKCS7: Int32 = 1

public class EVP {
    var evp: UInt64 = 0
    var enoutLen: Int32 = 0
    var enoutput: ArrayList<UInt8>
    var deoutLen: Int32 = 0
    var deoutput: ArrayList<UInt8>
    
    public init(){
        let e: UInt64 = unsafe { EVP_CIPHER_CTX_new() }
        this.evp = e
        this.enoutLen = 0
        this.enoutput = ArrayList<UInt8>()
        this.deoutLen = 0
        this.deoutput = ArrayList<UInt8>()
    }
    func free() {
        unsafe { EVP_CIPHER_CTX_free(this.evp) }
    }
    func getEvp(): UInt64 {
        this.evp
    }
    ~init() {
        unsafe { EVP_CIPHER_CTX_free(evp) }
    }

    func encryptInit(cipher: CIPHER, key: Array<UInt8>, iv: Array<UInt8>): Unit {
        let k: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(key) }
        let i: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(iv) }
        let ret: Int32 = unsafe { EVP_EncryptInit(this.evp, cipher.getCipher(), k.pointer, i.pointer) }
        if(ret != 1) {
            throw CryptoException("encrypt init error")
        }
    }

    func setPadding(pad: Int32): Unit {
        let ret: Int32 = unsafe { EVP_CIPHER_CTX_set_padding(this.evp, pad) }
        if(ret != 1) {
            throw CryptoException("Set Padding error")
        }
    }

    func encryptUpdate(input: Array<UInt8>): Array<UInt8> {
        let len: Int64 = input.size
        let i: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(input) }
        var e: Array<UInt8> = Array<UInt8>(len, item: 0)
        let o: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(e) }
        let l: Int32 = 0
        let ptr = unsafe { malloc(4) }
        let outl = unsafe {CPointer<Int32>(ptr)}
        unsafe { outl.write(l)}
        let ret: Int32 = unsafe { EVP_EncryptUpdate(this.evp, o.pointer, outl, i.pointer, Int32(input.size)) }
        if(ret != 1) {
            throw CryptoException("encrypt update error")
        }
        this.enoutLen = unsafe { outl.read()}
        var res: ArrayList<UInt8> = ArrayList<UInt8>(Int64(this.enoutLen))
        for(i in 0..Int64(this.enoutLen)) {
            let item = unsafe { o.pointer.read(i) }
            res.append(item)
        }
        unsafe {
            releaseArrayRawData(i) 
            releaseArrayRawData(o)
            free(outl)
        }
        this.enoutput = res
        return this.enoutput.toArray()
    }

    
    func encryptFinal(): Array<UInt8> {
        var e: Array<UInt8> = Array<UInt8>(Int64(this.enoutLen), item: 0)
        let o: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(e) }
        let ptr = unsafe { malloc(4) }
        let outl = unsafe {CPointer<Int32>(ptr)}
        unsafe { outl.write(this.enoutLen)}
        let ret: Int32 = unsafe { EVP_EncryptFinal(this.evp, o.pointer, outl) }
        if(ret != 1) {
            throw CryptoException("encrypt final error")
        }
        var padOut: ArrayList<UInt8> = ArrayList<UInt8>()
        let len: Int32 = unsafe { outl.read()}

        for(i in 0..Int64(len)) {
            let item = unsafe { o.pointer.read(i) }
            padOut.append(item)
        }
        unsafe { 
            releaseArrayRawData(o)    
        }
        this.enoutput.appendAll(padOut)
        return this.enoutput.toArray()
    }


    func decryptInit(cipher: CIPHER, key: Array<UInt8>, iv: Array<UInt8>): Unit {
        let k: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(key) }
        let i: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(iv) }
        let ret: Int32 = unsafe { EVP_DecryptInit(this.evp, cipher.getCipher(), k.pointer, i.pointer) }
        if(ret != 1) {
            throw CryptoException("decrypt init error")
        }
    }

    func decryptUpdate(input: Array<UInt8>): Array<UInt8> {
        let len: Int64 = input.size
        let i: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(input) }
        var d: Array<UInt8> = Array<UInt8>(len, item: 0)
        let o: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(d) }
        let l: Int32 = 0
        let ptr = unsafe { malloc(4) }
        let outl = unsafe {CPointer<Int32>(ptr)}
        unsafe { outl.write(l)}
        let ret: Int32 = unsafe { EVP_DecryptUpdate(this.evp, o.pointer, outl, i.pointer, Int32(input.size)) }
        if(ret != 1) {
            throw CryptoException("decrypt update error")
        }
        this.enoutLen = unsafe { outl.read()}
        var res: ArrayList<UInt8> = ArrayList<UInt8>(Int64(this.enoutLen))
        for(i in 0..Int64(this.enoutLen)) {
            let item = unsafe { o.pointer.read(i) }
            res.append(item)
        }
        unsafe {
            releaseArrayRawData(i) 
            releaseArrayRawData(o)
            free(outl)
        }
        this.deoutput = res
        return this.deoutput.toArray()
    }

    
    func decryptFinal(): Array<UInt8> {
        var d: Array<UInt8> = Array<UInt8>(Int64(this.enoutLen), item: 0)
        let o: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(d) }
        let ptr = unsafe { malloc(4) }
        let outl = unsafe {CPointer<Int32>(ptr)}
        unsafe { outl.write(this.enoutLen)}
        let ret: Int32 = unsafe { EVP_DecryptFinal(this.evp, o.pointer, outl) }
        if(ret != 1) {
            throw CryptoException("decrypt final error")
        }
        var padOut: ArrayList<UInt8> = ArrayList<UInt8>()
        let len: Int32 = unsafe { outl.read()}

        for(i in 0..Int64(len)) {
            let item = unsafe { o.pointer.read(i) }
            padOut.append(item)
        }
        unsafe { 
            releaseArrayRawData(o)    
        }
        this.deoutput.appendAll(padOut)
        return this.deoutput.toArray()
    }


    public func encrypt(cipher: CIPHER, 
                        input: Array<UInt8>,
                        key: Array<UInt8>, 
                        iv: Array<UInt8>): Array<UInt8> {

        encryptInit(cipher, key, iv)      
        setPadding(EVP_PADDING_PKCS7)
        encryptUpdate(input)
        let result: Array<UInt8> = encryptFinal()
        free()  
        return result
    }

    public func decrypt(cipher: CIPHER, 
                        input: Array<UInt8>,
                        key: Array<UInt8>, 
                        iv: Array<UInt8>): Array<UInt8> {

        decryptInit(cipher, key, iv)      
        setPadding(EVP_PADDING_PKCS7)
        decryptUpdate(input)
        let result: Array<UInt8> = decryptFinal()
        free()  
        return result
    }


}