@echo on

set project_path=%~dp0

cd openssl_c\src\
make clean
make 

cd ../../
cd lib
ren libmycrypto.so libmycrypto.dll
cd ..
cpm build -V
pause
