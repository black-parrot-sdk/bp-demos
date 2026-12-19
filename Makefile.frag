BP_DEMOS = \
  sample   \
  lfs_demo \
  lfs_test \
  terminal \
  scratchpad \
	tcp_server \
	tcp_client \
	ssl_server \
	ssl_client

lfs_demo_input_files := hello.txt

# Files and directories in the image, relative to src/lfs_test
lfs_test_input_files := hello.txt lines.txt dir
# 32 KiB image, 16 descriptors: small enough to fill quickly in simulation
lfs_test_mklfs_args := -n 16 128 256
