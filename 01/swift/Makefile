TARGET := 01_1
SRCS := 01_1.swift

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(SRCS)
	swiftc $(SRCS) -o $(TARGET) $(LDFLAGS)

clean:
	rm $(TARGET)
