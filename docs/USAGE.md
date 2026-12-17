[Home](../README.md) · [Models & Benchmarks](MODELS.md) · [Selection Plan](PLAN.md) · **Usage**

# Usage

Formatted **exFAT** for Windows and Linux (Ubuntu / HiveOS). Plug into a **USB 3** port for faster loading.

## 1. Quick Launch on Your Mining Rigs (`RUN-RIG.cmd`)

Double-click **`RUN-RIG.cmd`** or run `scripts\run-rig.ps1` directly. It automatically picks part `00001` for split GGUFs, attaches `--mmproj` when present, enables FlashAttention (`-fa on`), and forces PCIe-riser-safe `--split-mode layer`.

```powershell
# Rig 1 — 6x RTX 3070 Ti (48 GB VRAM): Qwen4 35B-A3B + Vision
.\scripts\run-rig.ps1 -Rig 3070ti

# Rig 2 — 6x RTX 3080 Ti (72 GB VRAM): Qwen3.5 122B-A10B (100% in VRAM)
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
  -ngl 99 -fa on -c 65536 --split-mode layer --rpc 192.168.1.51:50052 --host 0.0.0.0 --port 8080
```

## 3. Vision, OCR & Embeddings (`llama-server`)

```powershell
# Document / PDF / table OCR to Markdown (low temp prevents hallucinations)
llama-server -m D:\models\glm-ocr\GLM-OCR-Q8_0.gguf `
  --mmproj D:\models\glm-ocr\mmproj-GLM-OCR-Q8_0.gguf -ngl 99 -c 16384 --temp 0.1 --port 8082

# Local embeddings server (OpenAI /v1/embeddings compatible)
llama-server -m D:\models\qwen3-embedding-4b\Qwen3-Embedding-4B-Q4_K_M.gguf `
  --embeddings -ngl 99 --port 8083
```

## 4. Image & Video Generation (Pin to Specific GPUs)

Because each rig has 6 GPUs, pin image/video workers to individual cards with `CUDA_VISIBLE_DEVICES`:

```powershell
# ComfyUI (with ComfyUI-GGUF custom node) on GPU 0 of Rig 2 (RTX 3080 Ti 12 GB)
$env:CUDA_VISIBLE_DEVICES="0"
python main.py --listen 0.0.0.0 --port 8188
```

Drop the GGUFs from `models\flux2-klein-9b\`, `models\qwen-image-2.1-turbo\`, `models\z-image-turbo\`, and `models\wan2.2-ti2v-5b\` into ComfyUI's `models/unet/` (or `models/diffusion_models/`) folder—or load them directly with `stable-diffusion.cpp`.

## 5. Voice (STT & TTS) and Music

- **Whisper (`whisper.cpp`):**
  ```powershell
  whisper-cli -m D:\models\whisper-large-v3-turbo\ggml-large-v3-turbo-q8_0.bin -f audio.wav
  ```
- **Kokoro-82M TTS:** Load `D:\models\kokoro-82m-tts` with `kokoro-onnx` (runs near-instant on CPU or GPU).
- **Qwen3-TTS & ACE-Step 1.5:** GGUF weights live in `D:\models\qwen3-tts-0.6b` and `D:\models\ace-step-1.5`.

## 6. LM Studio & Ollama

- **LM Studio:** Open **My Models → Change Models Directory → `D:\models`**. Multi-part models (`*-00001-of-00002.gguf`) and sibling `mmproj` files are detected automatically.
- **Ollama:** Prefer `llama.cpp` or LM Studio for USB use (`ollama create` copies weights to your OS drive).

## Notes

- **Clean up old removed model:** If you previously downloaded `gpt-oss-120b-abl` (~59 GB), delete `D:\models\gpt-oss-120b-abl` to reclaim space before running `START-DOWNLOAD.cmd`.
- **Portable runtimes:** Keep a `D:\tools\` folder with the CUDA 12 (for your 3070 Ti / 3080 Ti rigs) and Vulkan (for AMD/any GPU) zip releases of `llama.cpp`, `whisper.cpp`, and `stable-diffusion.cpp` so the drive is 100% self-contained offline.
