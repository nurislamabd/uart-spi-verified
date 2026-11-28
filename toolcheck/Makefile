# cocotb makefile for the toolchain check.
# Usage: make            (Icarus, default)
#        make SIM=verilator
SIM ?= icarus
TOPLEVEL_LANG = verilog
VERILOG_SOURCES = $(CURDIR)/counter.sv
COCOTB_TOPLEVEL = counter
COCOTB_TEST_MODULES = test_counter

# Use Ubuntu's Icarus (/usr/bin): the OSS CAD Suite vvp wrapper breaks cocotb's embedded Python.
ifeq ($(SIM),icarus)
ifneq ($(wildcard /usr/bin/iverilog),)
ICARUS_BIN_DIR ?= /usr/bin
endif
endif

include $(shell cocotb-config --makefiles)/Makefile.sim
