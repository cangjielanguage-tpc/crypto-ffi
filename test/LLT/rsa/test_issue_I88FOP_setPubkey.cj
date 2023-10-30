// DEPENDENCE: pkcs1_pub.pem
// DEPENDENCE: pkcs8_pub.pem
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import rsacj.*
from encoding import base64.*

main() {       
    let data1 = "MIGJAoGBAKzZIZO1pB/dug1n0VvJusVM4pAD7PZFYPcWT9E7Z9hhfWdCNhxRFjiSHJu/75WHiTuujbxDfdCH0ZqBJ016PiZP9VUtckJyZKa+yHCUnY8bugaJTSbiR/sfmcXhP3Tohl1hq7hXri4+ELobuZztZCs0OvThaOM48R2H/pIz4/CbAgMBAAE="
    let pubKeyData1 = fromBase64String(data1).getOrThrow()
    var pubk1: RSAPublicKey = RSA.setPublicKey(pubKeyData1)
    var key1: Array<UInt8> = pubk1.getPublicKey()
    
    let data2 = "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCs2SGTtaQf3boNZ9FbybrFTOKQA+z2RWD3Fk/RO2fYYX1nQjYcURY4khybv++Vh4k7ro28Q33Qh9GagSdNej4mT/VVLXJCcmSmvshwlJ2PG7oGiU0m4kf7H5nF4T906IZdYau4V64uPhC6G7mc7WQrNDr04WjjOPEdh/6SM+PwmwIDAQAB"
    let pubKeyData2 = fromBase64String(data2).getOrThrow()
    var pubk2: RSAPublicKey = RSA.setPkcs8PublicKey(pubKeyData2)
    var key2: Array<UInt8> = pubk2.getPkcs8PublicKey()

    if(pubKeyData1 != key1 || pubKeyData2 != key2) {
        return -1
    }
    pubk1.free()
    pubk2.free()
    return 0
}
