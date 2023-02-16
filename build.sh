#! /bin/bash

cryptocj_path=$(pwd)

# Compilation Tools Folder
if [ ! -d "${cryptocj_path}/tool/" ];then
    mkdir ${cryptocj_path}/tool
fi

# lib
if [ ! -d "${cryptocj_path}/lib/" ];then
    mkdir ${cryptocj_path}/lib
fi

# libcrypto.so
if [ -f "${cryptocj_path}/lib/libcrypto.so" ];then
    echo "libcrypto.so existence"
    else
    echo pull openssl
    cd ${cryptocj_path}/tool
    git clone https://github.com/openssl/openssl.git
    # make openssl file
    echo make libcrypto.so start
    cd ${cryptocj_path}/tool/openssl/
    rm -rf ${cryptocj_path}/tool/openssl/Configurations/platform/Unix.pm
    cp ${cryptocj_path}/openssl_c/Unix.pm ${cryptocj_path}/tool/openssl/Configurations/platform/
    ./config
    make all
    cp ${cryptocj_path}/tool/openssl/libcrypto.so ${cryptocj_path}/lib
    echo make libcrypto.so end
fi

# libmycrypto.so

if [ -f "${cryptocj_path}/lib/libmycrypto.so" ];then
    echo "lib/libmycrypto.so existence"
    else
    cd  ${cryptocj_path}/openssl_c/src
    echo make libmycrypto.so start
    make clean
    make
    echo make libmycrypto.so end
fi

# make cryptocj
if [ -d "${cryptocj_path}/ci_test/" ];then
    echo "ci_test existence"
    else 
    echo "git pull testJekins"
    cd ${cryptocj_path}/tool
    git clone https://gitee.com/HW-PLLab/testJekins
    cp -r ${cryptocj_path}/tool/testJekins/src/ci_test ${cryptocj_path}/
fi

echo start build cryptocj 
python3 ${cryptocj_path}/ci_test/main.py build
echo end build cryptocj 

