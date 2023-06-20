package evpcj

from cryptocj import utils.*

public class CIPHER {
    var cipher: UInt64 = 0
    var name: String = ""

    public init(){
        let c: UInt64 = unsafe { EVP_enc_null() }
        this.cipher = c
        this.name = ""
    }
    public init(c: UInt64){
        this.cipher = c
        this.name = ""
    }

    public init(c: UInt64, name: String){
        this.cipher = c
        this.name = name
    }
    
    public func free() {
        unsafe { EVP_CIPHER_CTX_free(this.cipher) }
    }
    public func getCipher(): UInt64 {
        this.cipher
    }
    public func getName(): String {
        this.name
    }
}