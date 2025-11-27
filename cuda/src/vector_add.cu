#include <cstdio>
#include <vector>

#include <cuda_runtime.h>

__global__ void vectorAdd(const float* a, const float* b, float* c, int n) {
    const int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx < n) {
        c[idx] = a[idx] + b[idx];
    }
}

int main() {
    constexpr int N = 1 << 20;  // 1,048,576 elements
    constexpr size_t BYTES = N * sizeof(float);

    std::vector<float> hA(N, 1.0f);
    std::vector<float> hB(N, 2.0f);
    std::vector<float> hC(N, 0.0f);

    float *dA = nullptr, *dB = nullptr, *dC = nullptr;
    cudaMalloc(&dA, BYTES);
    cudaMalloc(&dB, BYTES);
    cudaMalloc(&dC, BYTES);

    cudaMemcpy(dA, hA.data(), BYTES, cudaMemcpyHostToDevice);
    cudaMemcpy(dB, hB.data(), BYTES, cudaMemcpyHostToDevice);

    const int threads = 256;
    const int blocks = (N + threads - 1) / threads;
    vectorAdd<<<blocks, threads>>>(dA, dB, dC, N);
    cudaDeviceSynchronize();

    cudaMemcpy(hC.data(), dC, BYTES, cudaMemcpyDeviceToHost);

    printf("hC[0]=%.1f hC[last]=%.1f\n", hC.front(), hC.back());

    cudaFree(dA);
    cudaFree(dB);
    cudaFree(dC);
    return 0;
}

