<div align="center">

# llm-usb

**An offline-first archive of top-compared open-weight, abliterated & heretic GGUF models — built to outlive delistings, policy shifts, and 404s.**

![Models](https://img.shields.io/badge/Models-8_Curated-6366F1?style=flat-square)
![Total Size](https://img.shields.io/badge/Archive-~199_GB-0EA5E9?style=flat-square)
![Format](https://img.shields.io/badge/Format-GGUF-10B981?style=flat-square)
![Mode](https://img.shields.io/badge/Mode-Offline_First-F59E0B?style=flat-square)

[Why Archive](#why-archive) · [Quick Start](#quick-start) · [Models & Benchmarks](docs/MODELS.md) · [Selection Plan](docs/PLAN.md) · [Usage](docs/USAGE.md)

</div>

---

## Why Archive

Open-weight, abliterated, and heretic models live in a moving regulatory and moderation grey area — selective Hugging Face takedowns, tightening platform policies, and shifting open-weight rules mean a repo that's up today can 404 tomorrow.

**llm-usb** is a reproducible, resumable manifest of the strongest open-weight models across every hardware tier (8 GB laptops to 96 GB workstations), benchmarked against frontier cloud APIs and structured to live offline on a single exFAT USB drive.

> [!NOTE]
> **Weights are not stored in this repo.** Git tracks only the manifest (`models.tsv`), scripts, and docs. The ~199 GB of GGUF files are pulled directly from Hugging Face into `models/`.

## Quick Start

1. Clone or copy this repo onto an **exFAT** or **NTFS** drive with ~200 GB free (FAT32 has a 4 GB file limit).
2. Install the Hugging Face CLI:
   ```powershell
   pip install -U huggingface_hub
   ```
3. Double-click **`START-DOWNLOAD.cmd`** to download or resume the full archive.
4. Double-click **`CHECK-STATUS.cmd`** anytime to verify progress.

Mirror specific tiers only:
```powershell
.\scripts\download.ps1 -Tier laptop,desktop
```

## Layout

| Path | Purpose |
| --- | --- |
| `START-DOWNLOAD.cmd` | Download or resume the archive |
| `CHECK-STATUS.cmd` | Per-model progress vs. manifest |
| `models.tsv` | Source-of-truth manifest (tier, repo, file, size) |
| `scripts/` | Resumable PowerShell downloader & status scripts |
| `docs/MODELS.md` | Task picks, benchmarks vs. frontier APIs, catalog |
| `docs/PLAN.md` | Hardware tiers, abliterated vs. stock, NASA tier |
| `docs/USAGE.md` | Running models offline in LM Studio, llama.cpp, and Ollama |
| `models/` | Downloaded GGUF weights (git-ignored) |

## Disclaimer

Abliterated and heretic models have their refusal behavior removed and can generate harmful content. Each model keeps its upstream license (Apache 2.0 for Qwen and gpt-oss; Gemma Terms of Use for Gemma). You are responsible for how you use them.
