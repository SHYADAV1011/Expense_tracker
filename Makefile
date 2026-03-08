CC      = gcc
CFLAGS  = -Wall -Wextra -pedantic -std=c11 -Iinclude
SRC     = src/main.c src/hash_table.c src/sales.c
TARGET  = sales_system

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET)

clean:
	rm -f $(TARGET)

.PHONY: all clean
