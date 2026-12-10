<div align="center">

# llm-usb

**Keep the best open-weight, abliterated, and heretic LLMs on a single USB drive.**

![Models](https://img.shields.io/badge/Models-8_Curated-6366F1?style=flat-square)
![Archive](https://img.shields.io/badge/Archive-~199_GB-0EA5E9?style=flat-square)
![Format](https://img.shields.io/badge/Format-GGUF-10B981?style=flat-square)
![Offline](https://img.shields.io/badge/Mode-Offline_First-F59E0B?style=flat-square)

[Quick Start](#quick-start) · [Models & Benchmarks](docs/MODELS.md) · [Selection Plan](docs/PLAN.md) · [Usage](docs/USAGE.md)

</div>

---

## Why This Exists

Good open-weight models disappear. Repos get delisted, policies shift, and links 404.

**llm-usb** turns any 250 GB+ USB drive into a self-contained, offline AI library:
- **Curated, not bloated:** 8 top-ranked models covering 8 GB laptops up to 96 GB workstations, benchmarked against frontier cloud APIs.
- **One-click resumable sync:** Double-click a launcher to pull everything from Hugging Face. Stop anytime and resume without re-downloading.
- **Works anywhere:** exFAT-ready GGUF weights load directly in LM Studio, `llama.cpp`, or Ollama on Windows, macOS, and Linux.

> [!NOTE]
> **No weights are stored in this repo.** Git tracks only `models.tsv`, scripts, and docs. Running the downloader pulls the ~199 GB of GGUF files from Hugging Face into `models/`.

## Quick Start

1. Clone or copy this repo onto an **exFAT** or **NTFS** drive with at least 200 GB free (FAT32 caps files at 4 GB).
2. Install the Hugging Face CLI:
   ```powershell
   pip install -U huggingface_hub
   ```
3. Double-click **`START-DOWNLOAD.cmd`** to download or resume the archive.
4. Double-click **`CHECK-STATUS.cmd`** to check per-model progress.

Download specific hardware tiers only:
```powershell
.\scripts\download.ps1 -Tier laptop,desktop
```

## Layout

| Path | Purpose |
| --- | --- |
| `START-DOWNLOAD.cmd` | Download or resume the full archive |
| `CHECK-STATUS.cmd` | Compare downloaded files against `models.tsv` |
| `models.tsv` | Manifest (tier, Hugging Face repo, file pattern, size) |
| `scripts/` | Resumable PowerShell downloader and status scripts |
| `docs/MODELS.md` | Task picks, benchmarks vs. frontier APIs, drive catalog |
| `docs/PLAN.md` | Hardware tiers, abliterated vs. stock trade-offs, NASA tier |
| `docs/USAGE.md` | Running models offline in LM Studio, llama.cpp, and Ollama |
| `models/` | Downloaded GGUF weights (git-ignored) |

## Disclaimer

Abliterated and heretic models have their refusal behavior removed and can generate harmful content. Each model remains subject to its upstream license (Apache 2.0 for Qwen and gpt-oss; Gemma Terms of Use for Gemma). You are responsible for how you use them.
