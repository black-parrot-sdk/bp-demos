
include Makefile.frag

RISCV_GCC       = $(CROSS_COMPILE)gcc
RISCV_GCC_OPTS = -march=rv64gc -mabi=lp64d --specs=dramfs.specs --specs=perch.specs

MKLFS           = riscv64-unknown-elf-dramfs_mklfs
# Block size and count; a demo can set its own <demo>_mklfs_args
MKLFS_ARGS      = 128 64

.PHONY: all

all: $(addsuffix .riscv, $(BP_DEMOS))

tcp_server.riscv tcp_client.riscv ssl_server.riscv ssl_client.riscv:
	$(MAKE) $@ -C ./src/tcp_ssl
	cp ./src/tcp_ssl/build/$@ $@

%.riscv:
	$(RISCV_GCC) -o $@ $(wildcard src/$*/*.c) $(RISCV_GCC_OPTS) $(RISCV_LINK_OPTS)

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

