# jetson-lab

## Benchmarking CPU vs. GPU

In the following experiment, I benchmarked the performance of the CPU vs GPU adding 2 vectors, each 1 million elements long. I ran this addition multiple times to capture variance in the runtimes. Runtimes are in microseconds.
| Run #   |  CPU   |  GPU  |
| ------- | ------ | ----  |
| Run 0   | 6104   | 1576  |
| Run 1   | 6074   | 1492  |
| Run 2   | 5810   | 1261  |
| Run 3   | 5998   | 1493  |
| Run 4   | 5957   | 1454  |
| Run 5   | 6137   | 1517  |
| Run 6   | 5847   | 1461  |
| Run 7   | 5778   | 1176  |
| Run 8   | 5824   | 1238  |
| Run 9   | 6053   | 1499  |
| Mean    | 5958.2 | 1416.7|
| Variance| 18002.18 |19018.68 |

At roughly n=217,000 the GPU surpasses the CPU in performance.
