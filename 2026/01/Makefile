CC = gcc
LIB_DIR = ../lib
CFLAGS = -Wall -Wextra -g -I$(LIB_DIR)

TARGET = 01
JVP_COMMON_OBJ = $(LIB_DIR)/jvp-common.o
OBJS = main.o $(JVP_COMMON_OBJ)

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS)

main.o: main.c ${LIB_DIR}/jvp-common.h
	$(CC) $(CFLAGS) -c main.c

$(JVP_COMMON_OBJ): $(LIB_DIR)/jvp-common.c $(LIB_DIR)/jvp-common.h
	$(MAKE) -C $(LIB_DIR)

clean:
	rm -f main.o $(TARGET)

.PHONY: all clean
