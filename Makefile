CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -Wpedantic -g -O0
CPPFLAGS = -Icommon

DAY ?= 01
INPUT ?= inputs/day$(DAY).txt

TARGET = build/day$(DAY)
SOURCES = day$(DAY)/main.c $(wildcard common/*.c)
HEADERS = $(wildcard common/*.h day$(DAY)/*.h)

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(SOURCES) $(HEADERS) Makefile
	mkdir -p build
	$(CC) $(CPPFLAGS) $(CFLAGS) $(SOURCES) -o $@

run: $(TARGET)
	./$(TARGET) $(INPUT)

clean:
	rm -rf build
