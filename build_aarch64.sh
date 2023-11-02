#! /bin/bash
crypto4cj_path=$(cd `dirname $0`; pwd)
#crypto4cj_path=$(pwd)


# check libcryto.so
if [ ! -d "${crypto4cj_path}/lib/" ];then
    mkdir ${crypto4cj_path}/lib
    echo "Please copy libcryto.so to the folder ${crypto4cj_path}/lib."
    exit 1
fi

if [ ! -f "${crypto4cj_path}/lib/libcrypto.so" ];then
    echo "Please copy libcryto.so to the folder ${crypto4cj_path}/lib."
    exit 1
fi

# libmycrypto.so
cd ${crypto4cj_path}/openssl_c/src
if [ -f "Makefile" ];then
    make clean
fi

if [[ -n $(uname -a|grep "aarch64") ]];then
    ./configure
else
    ./configure --cc="aarch64-linux-gnu-gcc" --cross-prefix="aarch64-linux-gnu-"
fi
make

# crypto4cj
cd  ${crypto4cj_path}/
echo start build crypto4cj
cjpm build -V
cp ${crypto4cj_path}/lib/*.so ${crypto4cj_path}/build/release/crypto4cj/
echo end build crypto4cj
