[Home](../README.md) · [Models & Benchmarks](MODELS.md) · **Selection Plan** · [Usage](USAGE.md)

# Selection Plan

Curated in December 2026 via multi-agent benchmark audits around a **two-motherboard NVIDIA Ampere (`sm_86`) mining-rig setup** plus single-GPU desktop/laptop fallback, fitting on a single 250 GB USB SSD (~231 GB usable).

## Why This Architecture Fits Mining Rigs

1. **PCIe x1 risers → Layer Split (`--split-mode layer`):**  
   Mining risers cap link bandwidth (~250–900 MB/s). Tensor/row parallelism chokes on risers, whereas `llama.cpp` layer splitting only passes ~90–110 MB/s of activations once per GPU boundary—so **6× RTX 3070 Ti (48 GB)** and **6× RTX 3080 Ti (72 GB)** run 27B–122B LLMs at full GDDR6X speed even on a weak Celeron/i3 CPU.
2. **Ampere (`sm_86`) → GGUF over FP8:**  
   RTX 3070 Ti and 3080 Ti have native FP16, BF16, and INT8 Tensor Cores, **not** native FP8/FP4. Quantized GGUF weights (`Q4_K_M`, `IQ4_XS`, `Q3_K_M`, `Q8_0`) run cleanly across every card without FP8 fallback overhead.
3. **Zero Missing Offline Dependencies (`encoders` tier):**  
   Diffusion GGUFs fail offline without their exact companion text encoder and VAE. Every image and video model in `models.tsv` has its exact matching encoder and VAE bundled—never mix VAEs (`flux2-vae` ≠ `ae` ≠ `qwen_image_2.1_vae_bf16`).
4. **Verified Distills Only (No Overfit Hype):**  
   - **Included:** `Jackrong/Qwen3.5-9B-Claude-4.6-Opus-Reasoning-Distilled-v2` (+4.8% HumanEval, fixes stock 9B `<think>` loops, includes `mmproj`).
   - **Excluded:** `Fable-5-Coding-Distilled` (overfit 50-step LoRA capped at 4K context that breaks `<think>` loops) and `IQ2_XS` on 122B/177B for long-context coding (Unsloth multi-turn audits show 2-bit degradation at 128K–256K).

## Tier Budget (~200.9 GB of 231 GB)

| Tier | Target Hardware | Contents | Subtotal |
| --- | --- | --- | ---: |
| `single-gpu` | 1× 8–12 GB GPU / Laptop | Qwen3.5 4B, Qwopus3.5 9B v2 + `mmproj`, Gemma 4 12B | 15.5 GB |
| `rig-3070ti` | Rig 1 — 6× RTX 3070 Ti (48 GB) | Qwen3.8 27B + `mmproj`, Gemma 4 31B + `mmproj`, Qwen4 35B-A3B + `mmproj` | 66.2 GB |
| `rig-3080ti` | Rig 2 — 6× RTX 3080 Ti (72 GB) | Qwen3.5 122B-A10B (`IQ4_XS`, 100% VRAM + Q8 KV cache) | 61.5 GB |
| `image` | 1× 3070 Ti (8 GB) or 3080 Ti (12 GB) | Qwen-Image 2.1 Turbo, FLUX.2 Klein 9B, Z-Image-Turbo | 12.8 GB |
| `video` | 1× 3080 Ti (12 GB) | LTX-2.3 22B Distilled 1.1 (`Q3_K_M` + Video/Audio VAEs + Connector) | 13.7 GB |
| `encoders` | Companion files (CPU-offloaded on 8–12 GB) | Qwen3-4B, Qwen3-8B, Qwen3-VL-8B, Gemma-3-12B + 3 exact VAEs | 19.7 GB |
| `voice` | 1× GPU or CPU | Whisper large-v3-turbo, Kokoro-82M, Qwen3-TTS 0.6B | 2.8 GB |
| `utility` | 1× GPU or CPU | GLM-OCR, Qwen3-Embedding 4B, Qwen3-Reranker 4B, ACE-Step 1.5 | 8.7 GB |
| **Free Headroom** | — | Portable `llama.cpp` / `whisper.cpp` / `stable-diffusion.cpp` binaries & outputs | **~30.2 GB** |

## Dual-Rig RPC / NASA Tier (120 GB Combined VRAM)

Connecting **Rig 1 (48 GB)** + **Rig 2 (72 GB)** over LAN with `llama.cpp` `rpc-server` gives **120 GB total VRAM**, enough for:

| Model | Repo | Size | Notes |
| --- | --- | ---: | --- |
| **GLM-5.3-Flash** *(abliterated)* | [`huihui-ai/Huihui-GLM-5.3-Flash-abliterated-GGUF`](https://huggingface.co/huihui-ai/Huihui-GLM-5.3-Flash-abliterated-GGUF) | 95 GB *(IQ2)* | 92.0% Vals Mini-SWE, 91% GPQA |
| **Qwen3.8-Flash-Next** *(177B GSQ-RCO)* | [`SC117/Qwen3.8-Flash-Next-GSQ-RCO-abliterated-GGUF`](https://huggingface.co/SC117/Qwen3.8-Flash-Next-GSQ-RCO-abliterated-GGUF) | 78.1 GB *(IQ3_S)* | Use `-ot per_layer_token_embd=CPU` to fit Rig 2 alone if ≥64 GB RAM |
| **MiniMax-M2.7** *(230B MoE)* | `unsloth/MiniMax-M2.7-GGUF` | 83.6 GB *(UD-IQ3_S)* / 108.4 GB *(UD-IQ4_XS)* | 80% SWE-V, 94.2% AIME, zero 2-bit collapse |
