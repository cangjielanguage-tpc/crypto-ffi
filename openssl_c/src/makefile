IDIR =../include
CC=gcc
CFLAGS=-I$(IDIR)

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
	$(CC) -fPIC -Wall -c -o $@ $< $(CFLAGS) -L${LDIR} -lcrypto

$(EXEC): $(OBJ)
	$(CC) -shared -o $@ $^ $(CFLAGS) 
	@echo "-----------------------------OK-----------------------"

clean:
	rm -rf $(EXEC) $(OBJ)
