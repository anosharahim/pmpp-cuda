# pmpp-cuda

Personal CUDA scratchpad for working through *Programming Massively Parallel Processors* exercises. Each `.cu` file in `cuda/src/` captures a specific kernel implementation. 

## How to run kernels

```bash
# build everything (outputs go to cuda/build/)
make -C cuda

# build and run a single exercise, e.g., matmul.cu
make -C cuda run-matmul.cu

# clean generated binaries
make -C cuda clean
```

Override `CUDA_HOME` or `NVCC` if your CUDA toolkit lives somewhere else:

```bash
CUDA_HOME=/opt/cuda make -C cuda run-vector_add
```



