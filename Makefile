ARMCC ?= arm-linux-gnueabihf-gcc
SDL2_CONFIG ?= sdl2-config
TARGET ?= build/nextos-titan-loader
CFLAGS ?= -O2
CFLAGS += -std=c11 -Wall -Wextra -Werror $(shell $(SDL2_CONFIG) --cflags)
LDLIBS += $(shell $(SDL2_CONFIG) --libs)

.PHONY: all clean
all: $(TARGET)

$(TARGET): src/launcher/main.c src/launcher/runtime_adapter.c src/launcher/runtime_adapter.h
	mkdir -p build
	$(ARMCC) $(CFLAGS) src/launcher/main.c src/launcher/runtime_adapter.c -o $@ $(LDFLAGS) $(LDLIBS)

clean:
	rm -rf build
