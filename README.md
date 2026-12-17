<div align="center">

# llm-usb

**Self-contained offline AI toolkit for dual NVIDIA mining rigs (6× RTX 3070 Ti + 6× RTX 3080 Ti) and single-GPU PCs.**

![Models](https://img.shields.io/badge/Models-25_Verified_Entries-6366F1?style=flat-square)
![Archive](https://img.shields.io/badge/Archive-~201_GB-0EA5E9?style=flat-square)
![Format](https://img.shields.io/badge/Format-GGUF_%2B_ONNX-10B981?style=flat-square)
![Offline](https://img.shields.io/badge/Mode-Zero_Internet_Ready-F59E0B?style=flat-square)

[Quick Start](#quick-start) · [Hardware Setup](#hardware-setup) · [Models & Benchmarks](docs/MODELS.md) · [Selection Plan](docs/PLAN.md) · [Usage](docs/USAGE.md)

</div>

---

## Why This Exists

Good open-weight models disappear. Repos get delisted, policies shift, and links 404.

**llm-usb** turns a 250 GB USB SSD (`D:\`, ~231 GB usable) into a **100% self-contained offline AI library** covering **text, coding, vision (`mmproj`), image generation & editing, synced audio+video, OCR, voice (STT + TTS), two-stage RAG (embeddings + reranker), music, and every required companion text encoder & VAE**:
- **Tuned for dual mining rigs:** Built around two separate 6-GPU Ampere (`sm_86`) motherboards (**48 GB** + **72 GB** VRAM) using PCIe x1 riser-safe layer splitting (`--split-mode layer`) and GGUF quantization (no FP8 crashes).
- **Zero missing offline dependencies:** Bundles the exact matching text encoders (`Qwen3-4B`, `Qwen3-8B`, `Qwen3-VL-8B`, `Gemma-3-12B`) and VAEs (`flux2-vae`, `ae`, `qwen_image_2.1_vae_bf16`, `ltx-2.3` video/audio VAEs + connector) so diffusion models run with zero internet.
- **One-click resumable sync:** Double-click `START-DOWNLOAD.cmd` to pull or resume everything from Hugging Face.

> [!NOTE]
> **No weights are stored in this repo.** Git tracks only `models.tsv`, scripts, and docs. Running the downloader pulls ~200.9 GB into `models/`, leaving ~30 GB free on a 250 GB drive for portable runtimes and outputs.

## Hardware Setup

| Machine | GPUs | Total VRAM | Role |
| --- | --- | ---: | --- |
| **Rig 1 (Mobo 1)** | 6× RTX 3070 Ti (8 GB GDDR6X each) | **48 GB** | Daily coding (`Qwen4 35B-A3B`), dense coding/writing (`Qwen3.8 27B`, `Gemma 4 31B`), + single-card 8 GB image/voice/OCR/RAG/music workers |
| **Rig 2 (Mobo 2)** | 6× RTX 3080 Ti (12 GB GDDR6X each) | **72 GB** | Flagship `Qwen3.5 122B-A10B` **100% in VRAM**, 12 GB image & synced audio+video (`FLUX.2 Klein 9B`, `Qwen-Image 2.1`, `LTX-2.3 22B`), or 6 parallel workers |
| **Combined LAN (Optional)** | Rig 1 + Rig 2 via `llama.cpp` RPC | **120 GB** | Distributed cluster across both motherboards over Gigabit/2.5GbE LAN |
| **Single GPU / Laptop** | 1× 8–12 GB GPU (e.g. 3070 Ti / 3080 Ti / RX 7700 XT) | **8–12 GB** | `Qwopus3.5 9B v2` (+ vision), `Gemma 4 12B`, OCR, voice, RAG, and fast image gen |

## Quick Start

1. Clone or copy this repo onto an **exFAT** or **NTFS** drive with at least 220 GB free (FAT32 caps files at 4 GB).
2. Install the Hugging Face CLI:
   ```powershell
   pip install -U huggingface_hub
   ```
3. Double-click **`START-DOWNLOAD.cmd`** to download or resume the archive.
4. Double-click **`CHECK-STATUS.cmd`** to check per-model progress.
5. Double-click **`RUN-RIG.cmd`** to launch `llama-server` with PCIe-riser-safe multi-GPU flags (`--split-mode layer -ngl 999 -fa on`).

Download specific tiers only:
```powershell
.\scripts\download.ps1 -Tier single-gpu,rig-3070ti,image,encoders,voice,utility
```

## Layout

| Path | Purpose |
| --- | --- |
| `START-DOWNLOAD.cmd` | Download or resume the full archive |
| `CHECK-STATUS.cmd` | Compare downloaded files against `models.tsv` |
| `RUN-RIG.cmd` | Launch `llama-server` for Rig 1 (3070 Ti), Rig 2 (3080 Ti), or Single GPU |
| `models.tsv` | Manifest (tier, Hugging Face repo, comma-separated include patterns, size) |
| `scripts/` | Resumable downloader, status tracker, and multi-GPU rig launcher |
| `docs/MODELS.md` | Task picks per rig, benchmarks vs. frontier APIs, full verified catalog |
| `docs/PLAN.md` | Dual-rig architecture, Ampere `sm_86` quirks, companion encoder/VAE map, RPC tier |
| `docs/USAGE.md` | Multi-GPU `llama.cpp`, RPC clustering, vision, image, LTX-2.3 video, voice, RAG & OCR usage |
| `models/` | Downloaded weights (git-ignored) |

## Disclaimer

Abliterated and heretic LLMs have their refusal behavior removed and can generate harmful content. Each model remains subject to its upstream license (Apache 2.0 for Qwen, Z-Image, Kokoro; MIT for Whisper and ACE-Step; Gemma Terms of Use for Gemma; Black Forest Labs license for FLUX.2 Klein; Lightricks Community License for LTX-2.3). You are responsible for how you use them.
