# CUDA workspace

`cuda/` is a tiny scratchpad for Programming Massively Parallel Processors
exercises. It keeps everything in plain NVCC Make targets so you can focus on
writing kernels instead of wiring up build tooling.

## Layout

- `src/`: place `.cu` files here, one per exercise or experiment.
- `build/`: auto-created; contains the compiled binaries.

## Usage

```bash
# build every .cu file in src/ (outputs land in build/)
make

# run one of the built targets, e.g. vector_add
make run-vector_add

# remove build artifacts
make clean
```

If CUDA is installed somewhere non-standard, set `CUDA_HOME` or `NVCC`:

```bash
CUDA_HOME=/opt/cuda make
NVCC=/usr/local/cuda-12.4/bin/nvcc make
```

Feel free to copy `src/vector_add.cu` as a template for new answers. Keep notes
or experiment writeups in this folder (e.g. `notes.md`) so everything related to
GPU answers stays together.

