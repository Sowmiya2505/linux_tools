# Compiler
CC = gcc

# Directories
SRC_DIR = src
INC_DIR = include
BUILD_DIR = build
BIN_DIR = bin
INSTALL_DIR = $(BIN_DIR)/installed

# Flags
DEBUG_FLAGS = -g -Wall
RELEASE_FLAGS = -O2 -Wall

CFLAGS = $(DEBUG_FLAGS)

# Source files
SRC_FILES = $(wildcard $(SRC_DIR)/*.c)

# Common files
COMMON_SRC = $(filter-out \
$(SRC_DIR)/myls.c \
$(SRC_DIR)/mycat.c \
$(SRC_DIR)/mycp.c, \
$(SRC_FILES))

# Common object files
COMMON_OBJS = $(patsubst \
$(SRC_DIR)/%.c,\
$(BUILD_DIR)/%.o,\
$(COMMON_SRC))

# Targets
TARGETS = \
$(BIN_DIR)/myls \
$(BIN_DIR)/mycat \
$(BIN_DIR)/mycp

# Default target
all: $(TARGETS)

# myls
$(BIN_DIR)/myls: $(BUILD_DIR)/myls.o $(COMMON_OBJS)
	$(CC) $(CFLAGS) $^ -o $@

# mycat
$(BIN_DIR)/mycat: $(BUILD_DIR)/mycat.o $(COMMON_OBJS)
	$(CC) $(CFLAGS) $^ -o $@

# mycp
$(BIN_DIR)/mycp: $(BUILD_DIR)/mycp.o $(COMMON_OBJS)
	$(CC) $(CFLAGS) $^ -o $@

# Compile
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	$(CC) $(CFLAGS) -I$(INC_DIR) -MMD -c $< -o $@

# Debug build
debug:
	make CFLAGS="$(DEBUG_FLAGS)"

# Release build
release:
	make CFLAGS="$(RELEASE_FLAGS)"

# Install
install:
	mkdir -p $(INSTALL_DIR)
	cp $(BIN_DIR)/* $(INSTALL_DIR)

# Uninstall
uninstall:
	rm -f $(INSTALL_DIR)/*

# Package
package:
	tar -czf linux_tools.tar.gz .

# Clean
clean:
	rm -f $(BUILD_DIR)/*.o
	rm -f $(BUILD_DIR)/*.d
	rm -f $(BIN_DIR)/myls
	rm -f $(BIN_DIR)/mycat
	rm -f $(BIN_DIR)/mycp
	rm -f linux_tools.tar.gz

# Phony targets
.PHONY: all clean debug release install uninstall package

# Dependency files
-include $(BUILD_DIR)/*.d
