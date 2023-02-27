@echo on

set project_path=%~dp0

cd openssl_c\src\
md out
make clean
make 

cd ../../
cpm build -V 