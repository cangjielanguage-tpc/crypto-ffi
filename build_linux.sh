#! /bin/bash

cryptocj_path=$(pwd)

# lib
if [ ! -d "${cryptocj_path}/lib/" ];then
    mkdir ${cryptocj_path}/lib
fi

# libmycrypto.so
if [ -f "${cryptocj_path}/lib/libmycrypto.so" ];then
    echo "lib/libmycrypto.so existence"
    else
    cd  ${cryptocj_path}/openssl_c/src
    mkdir out
    echo make libmycrypto.so start
    make clean
    make
    echo make libmycrypto.so end
fi

cd  ${cryptocj_path}/
echo start build cryptocj 
cpm build -V
echo end build cryptocj 

