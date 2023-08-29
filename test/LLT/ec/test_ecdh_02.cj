// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from crypto4cj import eccj.*
main() {    
    var ecprib1: ECPrivateKey = EC.generateKey(CurvesId.NID_secp224k1)
    let ecpubder1: Array<UInt8> = ecprib1.getPublicKeyDER()
    let ecpub1: ECPublicKey = EC.setPublicKeyDER(CurvesId.NID_secp224k1, ecpubder1)
    
    var ecprib2: ECPrivateKey = EC.generateKey(CurvesId.NID_X9_62_c2pnb368w1)
    let ecpubder2: Array<UInt8> = ecprib2.getPublicKeyDER()
    let ecpub2: ECPublicKey = EC.setPublicKeyDER(CurvesId.NID_X9_62_c2pnb368w1, ecpubder2)
    
    let dhkey1: Array<UInt8> = EC.dhComputeKey(ecprib1, ecpub2)
    let dhkey2: Array<UInt8> = EC.dhComputeKey(ecprib2, ecpub1)
    //println(dhkey1)
    //println(dhkey2)

    if(dhkey1 != dhkey2) {
        return -1
    }
    return 0
}

