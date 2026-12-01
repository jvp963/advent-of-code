CC = gcc
CFLAGS = -Wall -Wextra -g

all: jvp-common.o

jvp-common.o: jvp-common.c jvp-common.h
	$(CC) $(CFLAGS) -c jvp-common.c -o jvp-common.o

clean:
	rm -f jvp-common.o

.PHONY: all clean
