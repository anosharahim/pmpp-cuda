include <cuda_runtime.h>

// Goal: Multiply matrix A and B using a CUDA kernal 

__global__ void matmul(const float* A, const float* B, float* C, int height, int width) {

    // get the idx for the current thread 
    row = blockIdx.y * blockDim.y + threadIdx.y;
    col = blockIdx.x * blockDim.x + threadIdx.x;

    // for each thread, we want to iterate through the row col of A and B and multiply them 
    float sum = 0.0f;
    for (int k=0; k<width; k++) { //assumes square matrix
        sum += A[row * width + k] * B[k * width + col];
    }

    // store the result in the output matrix
    C[row * width + col] = sum;
}

int main() {
    const int height = 1024;
    const int width = 1024;

    const int size = height * width;
    const size_t bytes = size * sizeof(float);

    // Allocate memory on host using malloc 
    h_matrixA = (float*)malloc(bytes);
    h_matrixB = (float*)malloc(bytes);
    h_matrixOutput = (float*)malloc(bytes);

    // Initialize matrices on host 
    std::fill(h_matrixA, h_matrixA + size, 1.0f);
    std::fill(h_matrixB, h_matrixB + size, 2.0f);

    // Allocate memory on device
    cudaMalloc(&d_matrixA, bytes);
    cudaMalloc(&d_matrixB, bytes);
    cudaMalloc(&d_matrixOutput, bytes);

    // Transfer to device
    cudaMemcpy(d_matrixA, h_matrixA, bytes, cudaMemcpyHostToDevice);
    cudaMemcpy(d_matrixB, h_matrixB, bytes, cudaMemcpyHostToDevice);
    cudaMemcpy(d_matrixOutput, h_matrixOutput, bytes, cudaMemcpyHostToDevice);

    // Launch kernel
    dimGrid = 4;
    dimBlock = height/4; // 256 threads per block

    matmul<<<dimGrid, dimBlock>>>(d_matrixA, d_matrixB, d_matrixOutput, height, width);

    cudaMemcpy(h_matrixOutput, d_matrixOutput, bytes, cudaMemcpyDeviceToHost);

    // Free memory
    free(h_matrixA);
    free(h_matrixB);
    free(h_matrixOutput);
    cudaFree(d_matrixA);
    cudaFree(d_matrixB);
    cudaFree(d_matrixOutput);

    // test matrixOutput result and return 0 if success lol 
    for (int i=0; i<height; i++) {
        for (int j=0; j<width; j++) {
            printf("%f ", h_matrixOutput[i * width + j]);
        }
        printf("\n");
    }

    return 0;  
    
}
