ASM = nasm
ASMPFLAGS = -felf64
LD = ld
LDFLAGS =

TARGET = hello
OBJS = hello.o
SRCS = hello.asm

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(LD) $(LDFLAGS) -o $@ $^

%.o: %.asm
	$(ASM) $(ASMPFLAGS) -o $@ $<

clean:
	rm -f $(OBJS) $(TARGET)
