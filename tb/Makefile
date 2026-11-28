# cocotb makefile for the project testbench.
# Week 1: points at uart_tx only. Change TOPLEVEL and add sources as the design grows
# (week 2: periph_top with all of rtl/*.sv).
SIM ?= icarus
TOPLEVEL_LANG = verilog

RTL_DIR = $(CURDIR)/../rtl
VERILOG_SOURCES = $(RTL_DIR)/baud_gen.sv $(RTL_DIR)/uart_tx.sv
COCOTB_TOPLEVEL = uart_tx
COCOTB_TEST_MODULES = tests.test_uart_tx

# Use Ubuntu's Icarus (/usr/bin): the OSS CAD Suite vvp wrapper breaks cocotb's embedded Python.
ifeq ($(SIM),icarus)
ifneq ($(wildcard /usr/bin/iverilog),)
ICARUS_BIN_DIR ?= /usr/bin
endif
endif
ifeq ($(SIM),verilator)
EXTRA_ARGS += --trace-fst --trace-structs
endif

# Dump waves with: make WAVES=1
include $(shell cocotb-config --makefiles)/Makefile.sim
