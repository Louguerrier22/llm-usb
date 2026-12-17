<div align="center">

# llm-usb

**Self-contained offline AI toolkit for dual NVIDIA mining rigs (6× RTX 3070 Ti + 6× RTX 3080 Ti) and single-GPU PCs.**

![Models](https://img.shields.io/badge/Models-17_Curated-6366F1?style=flat-square)
![Archive](https://img.shields.io/badge/Archive-~168_GB-0EA5E9?style=flat-square)
![Format](https://img.shields.io/badge/Format-GGUF_%2B_ONNX-10B981?style=flat-square)
![Offline](https://img.shields.io/badge/Mode-Offline_First-F59E0B?style=flat-square)

[Quick Start](#quick-start) · [Hardware Setup](#hardware-setup) · [Models & Benchmarks](docs/MODELS.md) · [Selection Plan](docs/PLAN.md) · [Usage](docs/USAGE.md)

</div>

---

## Why This Exists

Good open-weight models disappear. Repos get delisted, policies shift, and links 404.

**llm-usb** turns a 250 GB USB SSD (`D:\`, ~231 GB usable) into a complete offline AI library covering **text, coding, vision (`mmproj`), image generation, video, OCR, voice (STT + TTS), embeddings, and music**:
- **Tuned for dual mining rigs:** Built around two separate 6-GPU Ampere motherboards (**48 GB** + **72 GB** VRAM) using PCIe x1 riser-safe layer splitting (`--split-mode layer`) and GGUF quantization (native CUDA/Ampere `sm_86`, no FP8 crashes).
- **One-click resumable sync:** Double-click `START-DOWNLOAD.cmd` to pull or resume everything from Hugging Face.
- **Works anywhere:** exFAT-ready GGUF/ONNX weights load directly in `llama.cpp`, LM Studio, `whisper.cpp`, `stable-diffusion.cpp`, ComfyUI, or Ollama.

> [!NOTE]
> **No weights are stored in this repo.** Git tracks only `models.tsv`, scripts, and docs. Running the downloader pulls ~167.5 GB into `models/`, leaving ~63.5 GB free on a 250 GB drive for portable runtimes and outputs.

## Hardware Setup

| Machine | GPUs | Total VRAM | Role |
| --- | --- | ---: | --- |
| **Rig 1 (Mobo 1)** | 6× RTX 3070 Ti (8 GB GDDR6X each) | **48 GB** | Daily coding (`Qwen4 35B-A3B`), dense coding/writing (`Qwen3.8 27B`, `Gemma 4 31B`), + single-card 8 GB image/voice/OCR/RAG/music workers |
| **Rig 2 (Mobo 2)** | 6× RTX 3080 Ti (12 GB GDDR6X each) | **72 GB** | Flagship `Qwen3.5 122B-A10B` **100% in VRAM**, 12 GB image/video (`FLUX.2 Klein 9B`, `Qwen-Image 2.1`, `Wan 2.2 5B`), or 6 parallel workers |
| **Combined LAN (Optional)** | Rig 1 + Rig 2 via `llama.cpp` RPC | **120 GB** | Distributed cluster across both motherboards over Gigabit/2.5GbE LAN |
| **Single GPU / Laptop** | 1× 8–12 GB GPU (e.g. 3070 Ti / 3080 Ti / RX 7700 XT) | **8–12 GB** | `Qwen3.5 9B`, `Gemma 4 12B`, OCR, voice, embeddings, and fast image gen |

## Quick Start

1. Clone or copy this repo onto an **exFAT** or **NTFS** drive with at least 200 GB free (FAT32 caps files at 4 GB).
2. Install the Hugging Face CLI:
   ```powershell
   pip install -U huggingface_hub
   ```
3. Double-click **`START-DOWNLOAD.cmd`** to download or resume the archive.
4. Double-click **`CHECK-STATUS.cmd`** to check per-model progress.
5. Double-click **`RUN-RIG.cmd`** to launch `llama-server` with PCIe-riser-safe multi-GPU flags (`--split-mode layer -ngl 99 -fa on`).

Download specific tiers only:
```powershell
.\scripts\download.ps1 -Tier single-gpu,rig-3070ti,image,voice,utility
```

## Layout

| Path | Purpose |
| --- | --- |
| `START-DOWNLOAD.cmd` | Download or resume the full archive |
| `CHECK-STATUS.cmd` | Compare downloaded files against `models.tsv` |
| `RUN-RIG.cmd` | Launch `llama-server` for Rig 1 (3070 Ti), Rig 2 (3080 Ti), or Single GPU |
| `models.tsv` | Manifest (tier, Hugging Face repo, comma-separated include patterns, size) |
| `scripts/` | Resumable downloader, status tracker, and multi-GPU rig launcher |
| `docs/MODELS.md` | Task picks per rig, benchmarks vs. frontier APIs, drive catalog |
| `docs/PLAN.md` | Dual-rig architecture, mining-rig quirks, NASA/RPC tier |
| `docs/USAGE.md` | Multi-GPU `llama.cpp`, RPC clustering, vision, image, video, voice & OCR usage |
| `models/` | Downloaded weights (git-ignored) |

## Disclaimer

Abliterated and heretic LLMs have their refusal behavior removed and can generate harmful content. Each model remains subject to its upstream license (Apache 2.0 for Qwen, Z-Image, Wan 2.2, Kokoro; MIT for Whisper and ACE-Step; Gemma Terms of Use for Gemma; Black Forest Labs license for FLUX.2 Klein). You are responsible for how you use them.
