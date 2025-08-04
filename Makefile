# Directories
SRC_DIR = src
TB_DIR = testbench
SIM_DIR = sim

# Module name (for testbench selection)
MODULE = processor

# List of source files to compile (relative to SRC_DIR)
SRC_FILES = alu.v control_unit.v data_memory.v program_memory.v processor.v register_file.v

SRC = $(addprefix $(SRC_DIR)/, $(SRC_FILES))

# Testbench file
TB = $(TB_DIR)/$(MODULE)_tb.v

# Output executable and VCD path
OUT = $(SIM_DIR)/$(MODULE)

# Default target
all: run

compile:
	iverilog -o $(OUT).vvp $(SRC) $(TB)

run: compile
	vvp $(OUT).vvp

wave: run
	gtkwave $(OUT).vcd

clean:
	rm -f $(SIM_DIR)/*.vcd $(SIM_DIR)/*.vvp

.PHONY: all compile run clean wave