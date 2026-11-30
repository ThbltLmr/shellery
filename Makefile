CC ?= cc
CFLAGS = -std=c17 -Wall -Wextra -pedantic -g

shellery: src/main.c
	$(CC) $(CFLAGS) -o $@ $^

clean:
	rm -f shellery

.PHONY: clean
