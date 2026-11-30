CC ?= cc
CPPFLAGS = -D_POSIX_C_SOURCE=200809L -MMD -MP
CFLAGS = -std=c17 -Wall -Wextra -pedantic -g
SRCS = $(wildcard src/*.c)
OBJS = $(SRCS:.c=.o)

shellery: $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

src/%.o: src/%.c
	$(CC) $(CPPFLAGS) $(CFLAGS) -c -o $@ $<

-include $(OBJS:.o=.d)

clean:
	rm -f shellery src/*.o src/*.d

.PHONY: clean
