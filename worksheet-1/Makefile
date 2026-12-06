CC = gcc
CFLAGS = -m32
AS = nasm
ASFLAGS = -f elf -I$(SRC_DIR)/

SRC_DIR = src
COMMON_OBJS = $(SRC_DIR)/driver.o $(SRC_DIR)/asm_io.o
TARGETS = $(SRC_DIR)/task1 $(SRC_DIR)/task2_1 $(SRC_DIR)/task2_2 $(SRC_DIR)/task2_3

# Default rule: builds all executables
all: $(TARGETS)

# Shared object files
$(SRC_DIR)/driver.o: $(SRC_DIR)/driver.c
	$(CC) $(CFLAGS) -c $< -o $@

$(SRC_DIR)/asm_io.o: $(SRC_DIR)/asm_io.asm $(SRC_DIR)/asm_io.inc
	$(AS) $(ASFLAGS) $< -o $@

# Pattern rule to assemble any task*.asm into task*.o
$(SRC_DIR)/%.o: $(SRC_DIR)/%.asm $(SRC_DIR)/asm_io.inc
	$(AS) $(ASFLAGS) $< -o $@

# Link each executable
$(SRC_DIR)/task1: $(SRC_DIR)/task1.o $(COMMON_OBJS)
	$(CC) $(CFLAGS) $^ -o $@

$(SRC_DIR)/task2_1: $(SRC_DIR)/task2_1.o $(COMMON_OBJS)
	$(CC) $(CFLAGS) $^ -o $@

$(SRC_DIR)/task2_2: $(SRC_DIR)/task2_2.o $(COMMON_OBJS)
	$(CC) $(CFLAGS) $^ -o $@

$(SRC_DIR)/task2_3: $(SRC_DIR)/task2_3.o $(COMMON_OBJS)
	$(CC) $(CFLAGS) $^ -o $@

.PHONY: all clean

clean:
	rm -f $(SRC_DIR)/*.o $(TARGETS)