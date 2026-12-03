# C solutions:    make DAY=01 run
# Rust solutions: make rust DAY=02 BIN=part1
CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -Wpedantic -g -O0
CPPFLAGS = -Ic/common

DAY ?= 01
INPUT ?= inputs/day$(DAY).txt
BIN ?= part1

TARGET = build/day$(DAY)
SOURCES = c/day$(DAY)/main.c $(wildcard c/common/*.c)
HEADERS = $(wildcard c/common/*.h c/day$(DAY)/*.h)

.PHONY: all run rust clean

all: $(TARGET)

$(TARGET): $(SOURCES) $(HEADERS) Makefile
	mkdir -p build
	$(CC) $(CPPFLAGS) $(CFLAGS) $(SOURCES) -o $@

run: $(TARGET)
	./$(TARGET) $(INPUT)

rust:
	cd rust && cargo run -p day$(DAY) --bin $(BIN)

clean:
	rm -rf build rust/target
