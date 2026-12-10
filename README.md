<div align="center">

# llm-usb

**A portable library of top open-weight, uncensored GGUF models — from 8 GB laptops to 96 GB workstations.**

![Models](https://img.shields.io/badge/Models-8_Curated-6366F1?style=flat-square)
![Total Size](https://img.shields.io/badge/Total_Size-~199_GB-0EA5E9?style=flat-square)
![Format](https://img.shields.io/badge/Format-GGUF-10B981?style=flat-square)
![Drive](https://img.shields.io/badge/Drive-exFAT_USB-F59E0B?style=flat-square)

[Quick Start](#quick-start) · [Models & Benchmarks](docs/MODELS.md) · [Selection Plan](docs/PLAN.md) · [Usage](docs/USAGE.md)

</div>

---

> [!NOTE]
> **Weights are not stored in this repo.** Git tracks only the manifest (`models.tsv`), scripts, and docs. The ~199 GB of GGUF files are downloaded from Hugging Face into `models/`.

## Quick Start

1. Clone or copy this repo onto an **exFAT** or **NTFS** drive with ~200 GB free (FAT32 has a 4 GB file limit).
2. Install the Hugging Face CLI:
   ```powershell
   pip install -U huggingface_hub
   ```
3. Double-click **`START-DOWNLOAD.cmd`** to download or resume all models.
4. Double-click **`CHECK-STATUS.cmd`** anytime to check progress.

Download specific tiers only:
```powershell
.\scripts\download.ps1 -Tier laptop,desktop
```

## Layout

| Path | Purpose |
| --- | --- |
| `START-DOWNLOAD.cmd` | Download or resume all models |
| `CHECK-STATUS.cmd` | Per-model progress vs. manifest |
| `models.tsv` | Model manifest (tier, repo, file, size) |
| `scripts/` | PowerShell downloader & status scripts |
| `docs/MODELS.md` | Task picks, benchmarks vs. frontier models, catalog |
| `docs/PLAN.md` | Hardware tiers, abliterated vs. stock, NASA tier |
| `docs/USAGE.md` | Running models in LM Studio, llama.cpp, and Ollama |
| `models/` | Downloaded GGUF weights (git-ignored) |

## Disclaimer

Abliterated and heretic models have their refusal behavior removed and can generate harmful content. Each model keeps its upstream license (Apache 2.0 for Qwen and gpt-oss; Gemma Terms of Use for Gemma). You are responsible for how you use them.
