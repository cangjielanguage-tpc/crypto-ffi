IDIR =../include
CC=gcc

ifdef OS
	CFLAGS=-I$(IDIR) -fPIC -Wall -Wextra -Wfloat-equal -std=c11 -std=gnu11 -fstack-protector-strong -O2 -I../../include
	LDFLAGS=-Wall -Wextra -Wfloat-equal -std=c11 -std=gnu11 -shared -L../../lib -lcrypto
else
	ifeq ($(shell uname), Linux)
      	CFLAGS=-I$(IDIR) -fPIC -Wall -Wextra -Wfloat-equal -std=c11 -std=gnu11 -fstack-protector-strong -O2
		LDFLAGS=-Wall -Wextra -Wfloat-equal -Wl,-z,relro,-z,now,-z,noexecstack -std=c11 -std=gnu11 -shared
   endif
endif	

ODIR=out
LDIR =../../lib

SRCS=$(wildcard *.c)
OBJS=$(patsubst %.c, %.o, $(SRCS))

_DEPS = *.h
DEPS = $(patsubst %,$(IDIR)/%,$(_DEPS))

_OBJ = $(OBJS)
OBJ = $(patsubst %,$(ODIR)/%,$(_OBJ))

EXEC=${LDIR}/libmycrypto.so

$(ODIR)/%.o: %.c $(DEPS)
	$(CC) -c -o $@ $< $(CFLAGS) -L${LDIR} -lcrypto

$(EXEC): $(OBJ)
	$(CC) -o $@ $^ $(LDFLAGS)
	strip -s $(EXEC)
	@echo "-----------------------------OK-----------------------"

clean:
	rm -rf $(EXEC) $(OBJ)
