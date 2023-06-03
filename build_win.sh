#! /bin/bash
cryptocj_path=$(cd `dirname $0`; pwd)
#cryptocj_path=$(pwd)


# check libcryto.so
if [ ! -d "${cryptocj_path}/lib/" ];then
    mkdir ${cryptocj_path}/lib
    echo "Please copy libcryto.dll to the folder ${cryptocj_path}/lib."
    exit 1
fi

if [ ! -f "${cryptocj_path}/lib/libcrypto.dll" ];then
    echo "Please copy libcryto.dll to the folder ${cryptocj_path}/lib."
    exit 1
fi

# libmycrypto.so
cd ${cryptocj_path}/openssl_c/src
if [ -f "Makefile" ];then
    make clean
fi

./configure
make

# cryptocj
cd  ${cryptocj_path}/
echo start build cryptocj
cpm build -V
cp ${cryptocj_path}/lib/*.dll ${cryptocj_path}/build/cryptocj/
echo end build cryptocj
