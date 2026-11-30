CC ?= cc
CPPFLAGS = -D_POSIX_C_SOURCE=200809L
DEPFLAGS = -MMD -MP
CFLAGS = -std=c17 -Wall -Wextra -pedantic -g
SRCS = $(wildcard src/*.c)
HDRS = $(wildcard src/*.h)
OBJS = $(SRCS:.c=.o)

shellery: $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

src/%.o: src/%.c
	$(CC) $(CPPFLAGS) $(DEPFLAGS) $(CFLAGS) -c -o $@ $<

shellery-asan: $(SRCS) $(HDRS)
	$(CC) $(CPPFLAGS) $(CFLAGS) -fsanitize=address,undefined -o $@ $(SRCS)

asan: shellery-asan

-include $(OBJS:.o=.d)

clean:
	rm -f shellery shellery-asan src/*.o src/*.d

.PHONY: asan clean
