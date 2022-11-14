// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from cryptocj import hmaccj.*
from encoding import hex.*
from std import collection.*

main() { 
    var algorithm: AlgorithmType = AlgorithmType.MD5
    var key: Array<UInt8> = "test1280".toUtf8Array()
    var data: Array<UInt8> = "0123456789ABCDEF".toUtf8Array()
    var resArr: ArrayList<String> = ArrayList<String>()
    let arr: Array<AlgorithmType> = [AlgorithmType.SHA1, AlgorithmType.SHA224, AlgorithmType.SHA256, AlgorithmType.SHA384, AlgorithmType.SHA512, AlgorithmType.MD5]
    for(i in 0..arr.size) {
       var res = hmacFunc(arr[i], key, data, arr[i].getBits()) 
       resArr.append(res)
    }
    
    //println(resArr)
    let ret: Array<String> = ["e665c280cf27dacd1f1b6b053cb307f32ee32fd0", "e72c400c02606686be2a8f7b75dd30234944ba55d7ac60953e848609", "b75ddc670bb8c75296d3207bfa8549df81ba3ef33500593c9d644a03dbcc1e0d", "809f4653a5cc87ac82eaf3b95d7351406034198c13353b6c6cab8878c3ea2f1c607d5593b635e2d9718e95ba900f2939", "44f986af4ca102bfa133e7135994173e120399078e4fdbf2363c4ac975cc3ff67cbe235c7e3667a6120827118dc3ac8e54c949d7f6fdacc704cdf86b1c13a530", "5539dccd74dffdb0c671cc88c930bc25"]
    if(resArr.toArray() != ret) {
        return -1
    }
    return 0
}

func hmacFunc(algorithm: AlgorithmType, key: Array<UInt8>, data: Array<UInt8>, len: Int32): String {
    var md: Array<UInt8> = Array<UInt8>(Int64(len), item: 0)
    let hmac = HMACCJ()
    hmac.hmacInit(key, algorithm)
    hmac.hmacUpdate(data)
    hmac.hmacFinal(md)
    return toHexString(md)
}