CC = gcc
CFLAGS = -Wall -Wextra -g

TARGET = 01
OBJS = main.o jvp-common.o

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS)

main.o: main.c jvp-common.h
	$(CC) $(CFLAGS) -c main.c

jpv-common.o: jvp-common.c jvp-common.h
	$(CC) $(CFLAGS) -c jvp-common.c

clean:
	rm -f $(OBJS) $(TARGET)

.PHONY: all clean
