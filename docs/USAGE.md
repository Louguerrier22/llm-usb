[Home](../README.md) · [Models & Benchmarks](MODELS.md) · [Selection Plan](PLAN.md) · **Usage**

# Usage

Formatted **exFAT** for Windows and Linux (Ubuntu / HiveOS). Plug into a **USB 3** port for faster loading.

## 1. Quick Launch on Your Mining Rigs (`RUN-RIG.cmd`)

Double-click **`RUN-RIG.cmd`** or run `scripts\run-rig.ps1` directly. It automatically picks part `00001` for split GGUFs, attaches `--mmproj` when present, enables FlashAttention (`-fa on`), uses `-ngl 999`, adds Q8 KV cache (`-ctk q8_0 -ctv q8_0`) on Rig 2, and forces PCIe-riser-safe `--split-mode layer`.

```powershell
# Rig 1 — 6x RTX 3070 Ti (48 GB VRAM): Qwen4 35B-A3B + Vision
.\scripts\run-rig.ps1 -Rig 3070ti

# Rig 2 — 6x RTX 3080 Ti (72 GB VRAM): Qwen3.5 122B-A10B (100% in VRAM + Q8 KV)
.\scripts\run-rig.ps1 -Rig 3080ti

# Override model / context / port
.\scripts\run-rig.ps1 -Rig 3070ti -Model qwen3.8-27b-abl -Ctx 32768 -Port 8081

# Preview exact command without launching
.\scripts\run-rig.ps1 -Rig 3080ti -DryRun
```

> [!TIP]
> **Power & Thermals:** On 6-GPU Ampere rigs, cap each card's power limit (`nvidia-smi -pl 180` on 3070 Ti, `nvidia-smi -pl 240` on 3080 Ti). Inference is memory-bandwidth bound, so power limiting cuts heat and breaker load by ~30% with almost zero token/s loss.

## 2. Combine Both Motherboards Over LAN (120 GB VRAM via RPC)

Run `rpc-server` on **Rig 1 (6× 3070 Ti, 48 GB)** and attach it from **Rig 2 (6× 3080 Ti, 72 GB)**:

```bash
# On Rig 1 (6x 3070 Ti, e.g. 192.168.1.51)
rpc-server -H 0.0.0.0 -p 50052

# On Rig 2 (6x 3080 Ti) — uses all 12 GPUs (120 GB VRAM) over LAN
llama-server -m /mnt/usb/models/qwen3.5-122b-heretic/Qwen3.5-122B-A10B-heretic-v2.IQ4_XS.gguf \
  -ngl 999 -fa on -c 65536 -ctk q8_0 -ctv q8_0 --split-mode layer --rpc 192.168.1.51:50052 --host 0.0.0.0 --port 8080
```

## 3. Vision, OCR & Two-Stage RAG (`llama-server`)

```powershell
# Document / PDF / table OCR to Markdown (low temp prevents hallucinations)
llama-server -m D:\models\glm-ocr\GLM-OCR-Q8_0.gguf `
  --mmproj D:\models\glm-ocr\mmproj-GLM-OCR-Q8_0.gguf -ngl 999 -c 16384 --temp 0.1 --port 8082

# Stage 1: Local embeddings server (/v1/embeddings)
llama-server -m D:\models\qwen3-embedding-4b\Qwen3-Embedding-4B-Q4_K_M.gguf `
  --embeddings -ngl 999 --port 8083

# Stage 2: Local reranker server (/v1/rerank)
llama-server -m D:\models\qwen3-reranker-4b\Qwen3-Reranker-4B.Q4_K_M.gguf `
  --reranking --pooling rank -ngl 999 --port 8084
```

## 4. Offline Image & Synced Audio+Video (Exact Companion Pairing)

Pin ComfyUI (with `ComfyUI-GGUF`) or `stable-diffusion.cpp` to a single GPU (`$env:CUDA_VISIBLE_DEVICES="0"`). Never mix VAEs across models:

| Model (`models/diffusion_models/`) | Text Encoder (`models/text_encoders/`) | VAE (`models/vae/`) |
| --- | --- | --- |
| `qwen-image-2.1-turbo` | `enc-qwen3-vl-8b` | `vae-qwen-image-2.1` *(RGBA alpha)* |
| `flux2-klein-9b` | `enc-qwen3-8b` | `vae-flux2` *(`flux2-vae.safetensors`)* |
| `z-image-turbo` | `enc-qwen3-4b` | `vae-zimage` *(`ae.safetensors`)* |
| `ltx-2.3-22b-distilled` *(8 steps)* | `enc-gemma3-12b` + `ltx-2.3-22b-distilled_embeddings_connectors.safetensors` | `ltx-2.3-22b-distilled_video_vae` + `audio_vae` |

## 5. Voice (STT & TTS) and Music

- **Whisper (`whisper.cpp`):** `whisper-cli -m D:\models\whisper-large-v3-turbo\ggml-large-v3-turbo-q8_0.bin -f audio.wav`
- **Kokoro-82M TTS:** Load `D:\models\kokoro-82m-tts` with `kokoro-onnx` (CPU real-time, Apache 2.0).
- **Qwen3-TTS & ACE-Step 1.5:** GGUF weights live in `D:\models\qwen3-tts-0.6b` and `D:\models\ace-step-1.5`.

## 6. Cleanup & Portable Runtimes

- **Reclaim space before downloading:** Delete `D:\models\gpt-oss-120b-abl` (~59 GB) and optionally `D:\models\qwen3.5-9b-abl` (~5.2 GB, replaced by `qwopus3.5-9b-v2`) before running `START-DOWNLOAD.cmd`.
- **Portable runtimes:** Keep a `D:\tools\` folder with CUDA 12 (for your 3070 Ti / 3080 Ti rigs) and Vulkan (for AMD/any GPU) zip releases of `llama.cpp`, `whisper.cpp`, and `stable-diffusion.cpp` so the drive is 100% self-contained offline.
