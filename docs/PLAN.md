[Home](../README.md) · [Models & Benchmarks](MODELS.md) · **Selection Plan** · [Usage](USAGE.md)

# Selection Plan

Curated in December 2026 around a **two-motherboard NVIDIA Ampere mining-rig setup** plus single-GPU desktop/laptop fallback, fitting comfortably on a single 250 GB USB SSD (~231 GB usable).

## Why This Architecture Fits Mining Rigs

1. **PCIe x1 risers → Layer Split (`--split-mode layer`):**  
   Mining risers cap link bandwidth (~250–900 MB/s). Tensor/row parallelism chokes on risers, whereas `llama.cpp` layer splitting only passes small activation tensors once per GPU boundary—so **6× RTX 3070 Ti (48 GB)** and **6× RTX 3080 Ti (72 GB)** run 27B–122B LLMs at full GDDR6X speed even on a weak Celeron/i3 CPU.
2. **Ampere (`sm_86`) → GGUF over FP8:**  
   RTX 3070 Ti and 3080 Ti support CUDA 12, FlashAttention (`-fa on`), FP16, and BF16, but **not** native hardware FP8 (RTX 40/50 only). Quantized GGUF weights (`Q4_K_M`, `IQ4_XS`, `Q8_0`) run natively and fast across every card.
3. **Single-GPU VRAM ceiling for Diffusion:**  
   Image and video generators run on **one GPU per worker** (8 GB on 3070 Ti, 12 GB on 3080 Ti). Every image/video model in `models.tsv` is a 3–5.5 GB GGUF so it fits a single card cleanly—and you can run up to **6 independent image/video workers in parallel** per motherboard.
4. **Vision (`mmproj`) bundled with LLMs:**  
   GGUF LLMs cannot read images without their companion `mmproj` projector. `download.ps1` pulls each `mmproj` right into the model folder so `llama-server` and LM Studio detect it automatically.

## Abliterated vs. Stock

- **Qwen (3.5 / 3.8 / 4):** Abliterated (`huihui-ai`, `SC117`) — negligible quality loss.
- **Gemma 4:** Heretic builds (`llmfan46`, `culturerevolt`) — removes heavy refusals while keeping prose quality.
- **Dropped `gpt-oss-120b-abl` (59 GB):** Weak on SWE-bench (~16%) and duplicated `Qwen3.5 122B-A10B`. Dropping it freed 59 GB for vision `mmproj`, image gen, video, OCR, voice, embeddings, and music.
- **Pure coding alternative:** Swap `qwen4-35b-a3b-abl` for stock [`unsloth/Qwen4-35B-A3B-GGUF`](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF) (`UD-IQ4_XS/*,mmproj-BF16.gguf`).

## Tier Budget (~167.5 GB of 231 GB)

| Tier | Target Hardware | Contents | Subtotal |
| --- | --- | --- | ---: |
| `single-gpu` | 1× 8–12 GB GPU / Laptop | Qwen3.5 4B, Qwen3.5 9B, Gemma 4 12B | 14.6 GB |
| `rig-3070ti` | Rig 1 — 6× RTX 3070 Ti (48 GB) | Qwen3.8 27B + `mmproj`, Gemma 4 31B + `mmproj`, Qwen4 35B-A3B + `mmproj` | 66.2 GB |
| `rig-3080ti` | Rig 2 — 6× RTX 3080 Ti (72 GB) | Qwen3.5 122B-A10B (fits 100% in 72 GB VRAM) | 61.5 GB |
| `image` | 1× 3070 Ti (8 GB) or 3080 Ti (12 GB) | FLUX.2 Klein 9B, Qwen-Image 2.1 Turbo, Z-Image-Turbo | 12.8 GB |
| `video` | 1× 3080 Ti (12 GB) | Wan 2.2 TI2V 5B | 3.2 GB |
| `voice` | 1× GPU or CPU | Whisper large-v3-turbo, Kokoro-82M, Qwen3-TTS 0.6B | 2.8 GB |
| `utility` | 1× GPU or CPU | GLM-OCR, Qwen3-Embedding 4B, ACE-Step 1.5 | 6.4 GB |
| **Free Headroom** | — | Portable `llama.cpp` / `whisper.cpp` / `stable-diffusion.cpp` / ComfyUI encoders & outputs | **~63.5 GB** |

## Dual-Rig RPC / NASA Tier (120 GB Combined VRAM)

Connecting **Rig 1 (48 GB)** + **Rig 2 (72 GB)** over LAN with `llama.cpp` `rpc-server` gives **120 GB total VRAM**, enough to run these models (not in `models.tsv` by default so the 250 GB USB stays all-purpose):

| Model | Repo | Size |
| --- | --- | --- |
| **Qwen3.8-Flash-Next** *(abliterated)* | [`huihui-ai/Huihui-Qwen3.8-Flash-Next-abliterated-v2-GGUF`](https://huggingface.co/huihui-ai/Huihui-Qwen3.8-Flash-Next-abliterated-v2-GGUF) | 87 GB *(IQ4)* / 104 GB *(Q4)* |
| **DeepSeek-V4-Flash** *(abliterated)* | [`huihui-ai/Huihui-DeepSeek-V4-Flash-abliterated-ds4-GGUF`](https://huggingface.co/huihui-ai/Huihui-DeepSeek-V4-Flash-abliterated-ds4-GGUF) | 93 GB *(Q2)* |
| **GLM-5.3-Flash** *(abliterated)* | [`huihui-ai/Huihui-GLM-5.3-Flash-abliterated-GGUF`](https://huggingface.co/huihui-ai/Huihui-GLM-5.3-Flash-abliterated-GGUF) | 95 GB *(IQ2)* |
