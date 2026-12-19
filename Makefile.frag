BP_DEMOS = \
  eth_plic_demo \
  sample   \
  lfs_demo \
  lfs_test \
  terminal \
  scratchpad

lfs_demo_input_files := hello.txt

# Files and directories in the image, relative to src/lfs_test
lfs_test_input_files := hello.txt lines.txt dir
# 32 KiB image, 16 descriptors: small enough to fill quickly in simulation
lfs_test_mklfs_args := -n 16 128 256
