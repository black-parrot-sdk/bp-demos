
# Defaults for building in this directory of black-parrot-sdk. The SDK's
# top-level Makefile exports its own settings, which win over these.
BP_DIR         ?= $(abspath $(CURDIR)/..)
BP_INSTALL_DIR ?= $(BP_DIR)/install
CROSS_COMPILE  ?= riscv64-unknown-elf-
export PATH    := $(BP_INSTALL_DIR)/bin:$(PATH)

WITH_MARCH ?= rv64gc
WITH_MABI  ?= lp64d

include Makefile.frag

RISCV_GCC       = $(CROSS_COMPILE)gcc
RISCV_GCC_OPTS = -march=$(WITH_MARCH) -mabi=$(WITH_MABI) --specs=dramfs.specs --specs=perch.specs

MKLFS           = riscv64-unknown-elf-dramfs_mklfs
# Block size and count; a demo can set its own <demo>_mklfs_args
MKLFS_ARGS      = 128 64

.PHONY: all clean

all: $(addsuffix .riscv, $(BP_DEMOS))

.SECONDEXPANSION:

%.riscv: $$(wildcard src/$$*/*.c)
	$(RISCV_GCC) -o $@ $^ $(RISCV_GCC_OPTS) $(RISCV_LINK_OPTS)

lfs_demo.riscv: ./src/lfs_demo/lfs.c ./src/lfs_demo/main.c
	$(RISCV_GCC) -o $@ $^ $(RISCV_GCC_OPTS) $(RISCV_LINK_OPTS)

lfs_test.riscv: ./src/lfs_test/lfs.c ./src/lfs_test/main.c
	$(RISCV_GCC) -o $@ $^ $(RISCV_GCC_OPTS) $(RISCV_LINK_OPTS)

# target_input_files defined in Makefile.frag
src/%/lfs.c:
	cd $(dir $@); \
		$(MKLFS) $(or $($*_mklfs_args),$(MKLFS_ARGS)) $($(addsuffix _input_files, $*)) > $(notdir $@)

clean:
	rm -f *.riscv
	rm -f $(wildcard src/*/lfs.c)

