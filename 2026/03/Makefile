CC = gcc
LIB_DIR = ../lib
CFLAGS = -Wall -Wextra -g -I$(LIB_DIR)

TARGETS = part1 part2
JVP_COMMON_OBJ = $(LIB_DIR)/jvp-common.o
OBJS = main.o $(JVP_COMMON_OBJ)

all: $(TARGETS)

part1: part1.o $(JVP_COMMON_OBJ)
	$(CC) $(CFLAGS) -o $@ $^

part2: part2.o $(JVP_COMMON_OBJ)
	$(CC) $(CFLAGS) -o $@ $^

%.o: %.c ${LIB_DIR}/jvp-common.h
	$(CC) $(CFLAGS) -c $< -o $@

$(JVP_COMMON_OBJ): $(LIB_DIR)/jvp-common.c $(LIB_DIR)/jvp-common.h
	$(MAKE) -C $(LIB_DIR)

clean:
	rm -f part1.o part2.o $(TARGETS)

.PHONY: all clean
