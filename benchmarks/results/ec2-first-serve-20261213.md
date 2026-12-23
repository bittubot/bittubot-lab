# EC2 first serve, 2026-12-23

- Instance: g6.xlarge (1x NVIDIA L4), us-west-2
- Driver: 595.112.13 (host CUDA 13.2, container CUDA 13.0.3)
- Image: lmsysorg/sglang:v1.0.0
- Model: Qwen/Qwen3-8B (BF16)
- Launch: serving/sglang/run.sh, mem-fraction-static 0.85
- Weight download and load: 123.7 s
- Engine startup: about 211 s (excludes image pull)
- Weights: 15.28 GB
- KV cache pool: 23,621 tokens (3.24 GB)
- GPU memory when idle: 21,199 of 23,034 MiB
- Test request: 18 prompt tokens, 200 completion tokens, stopped at the max_tokens limit
- Session cost: 

## Problems and fixes
- Org blocked deploy keys (default); enabled under Member privileges.
- KV pool is smaller than the model's 40,960-token context; next: set --context-length.
- The SSM Terminal was so frustrating to work with