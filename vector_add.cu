#include <stdio.h>
#include <cuda_runtime.h>
#include <chrono>
#include <iostream>
#include <ratio>

__global__ void vectorAdd(int *a, int *b, int *c, int n) {

	int i = threadIdx.x + blockIdx.x * blockDim.x;
	if (i < n) {
		c[i] = a[i] + b[i];
	}
}


int main() {
	int n = 1000000;
	size_t bytes = n * sizeof(int);

	int *a, *b, *c, *d;

	cudaMallocManaged(&a, bytes);
	cudaMallocManaged(&b, bytes);
	cudaMallocManaged(&c, bytes);
	cudaMallocManaged(&d, bytes);
	for (int i = 0; i < n; i++) {
		a[i] = i;
		b[i] = i;
	}

	int blockSize = 256;
	int gridSize = (n + blockSize - 1) / blockSize;

	printf("Running vector addition on GPU with %d blocks of %d threads...\n", gridSize, blockSize);
	
	auto t1 = std::chrono::high_resolution_clock::now();
	vectorAdd<<<gridSize, blockSize>>>(a,b,c,n);
	// Note, synchronization MUST happen before you measure second kernel
	cudaDeviceSynchronize();
	auto t2 = std::chrono::high_resolution_clock::now();

	auto duration_nano = std::chrono::duration_cast<std::chrono::nanoseconds>(t2 - t1);
	auto duration_micro = std::chrono::duration_cast<std::chrono::microseconds>(t2 - t1);
	std::cout << "Elapsed time: " << duration_nano.count() << " nanoseconds.\n";
	std::cout << "Elapsed time: " << duration_micro.count() << " microseconds.\n";

	printf("Running vector addition on CPU\n");
	
		t1 = std::chrono::high_resolution_clock::now();
		for (int j = 0; j < n; j++) {
			d[j] = a[j] + b[j];
		}
		t2 = std::chrono::high_resolution_clock::now();

		duration_nano = std::chrono::duration_cast<std::chrono::nanoseconds>(t2 - t1);
		duration_micro = std::chrono::duration_cast<std::chrono::microseconds>(t2 - t1);
		std::cout << "Elapsed time: " << duration_nano.count() << " nanoseconds.\n";
		std::cout << "Elapsed time: " << duration_micro.count() << " microseconds.\n";
	printf("verifying results...\n");

	bool success = true;
	for (int i = 0; i < n; i++) {
		if (c[i] != a[i] + b[i]) {
			printf("Error at index %d: %d + %d != %d\n", i, a[i], b[i], c[i]);
			success = false;
			break;
		}
	}
	
	if (success) printf("Success! 1 million additions computed correctly on the Orin Nano!\n");

	cudaFree(a);
	cudaFree(b);
	cudaFree(c);

	return 0;
}
