[Home](../README.md) · **Models & Benchmarks** · [Selection Plan](PLAN.md) · [Usage](USAGE.md)

# Models & Benchmarks

## Pick by Task

| Task | Laptop (8–16 GB) | Desktop (24–32 GB) | Workstation (64–96 GB) |
| --- | --- | --- | --- |
| **Coding & Agents** | Qwen3.5 9B | Qwen4 35B-A3B *(or Qwen3.8 27B)* | Qwen4 35B-A3B *(fast)* / Qwen3.5 122B *(hard bugs)* |
| **Quick Scripts** | Gemma 4 12B | Gemma 4 31B / Qwen3.8 27B | Qwen3.5 122B |
| **Math & STEM** | Qwen3.5 9B | Qwen3.8 27B | Qwen3.5 122B-A10B |
| **Writing & Roleplay** | Gemma 4 12B | Gemma 4 31B | Gemma 4 31B |
| **Long Context** | Gemma 4 12B *(256K)* | Qwen4 35B-A3B *(1M)* | Qwen4 35B-A3B *(1M)* |
| **General Chat** | Qwen3.5 4B / 9B | Qwen4 35B-A3B | gpt-oss 120B |

- **Qwen4 35B-A3B vs. Qwen3.5 122B for coding:** Use Qwen4 35B-A3B for daily coding (3B active params = very fast). Save 122B for tough multi-file debugging.
- **gpt-oss 120B:** Skip for strict coding agents (weak on SWE-bench). Great for fast general chat.

## Benchmarks vs. Frontier Cloud

Base-model reference scores (Dec 2026). Abliteration + Q4 quantization typically costs ~1–2 points.

| Model | Params | Context | MMLU-Pro | LiveCodeBench | SWE-bench |
| --- | --- | --- | :---: | :---: | :---: |
| *Frontier Cloud (Claude / GPT / Gemini)* | *Closed API* | *200K–1M+* | *~89–92%* | *~85–90%* | *~85–86%+* |
| **Qwen3.5 122B-A10B** | 10B / 122B MoE | 256K | ~87%+ | ~81%+ | High |
| **Qwen4 35B-A3B** | 3B / 35B MoE | 1M | ~85–86% | ~80.4% | ~73.4% |
| **Qwen3.8 27B** | 27B Dense | 256K | ~86.1% | ~80.7% | ~62–77% |
| **Gemma 4 31B** | 30.7B Dense | 256K | ~85.2% | ~80.0% | Mid |
| **gpt-oss 120B** | MoE / 120B | 128K | High | Mid | Low (~16% Pro) |
| **Gemma 4 12B** | 12B Dense | 256K | Mid-High | Solid | — |
| **Qwen3.5 9B** | 9B Dense | 256K | Mid-High | Strong for size | — |
| **Qwen3.5 4B** | 4B Dense | 256K | Entry | Basic | — |

**Bottom line:** Top local models sit within **~4–6 points** of frontier APIs on reasoning and single-file coding, but trail by **~10–12+ points** on autonomous multi-file engineering (SWE-bench).

## Drive Catalog

| Folder (`models/`) | Tier | Quant | Size | Source |
| --- | --- | --- | ---: | --- |
| `qwen3.5-4b-abl` | Laptop | `Q4_K_M` | 2.5 GB | [mradermacher](https://huggingface.co/mradermacher/Huihui-Qwen3.5-4B-abliterated-GGUF) |
| `qwen3.5-9b-abl` | Laptop | `Q4_K_M` | 5.2 GB | [mradermacher](https://huggingface.co/mradermacher/Huihui-Qwen3.5-9B-abliterated-GGUF) |
| `gemma4-12b-heretic` | Laptop | `Q4_K_M` | 6.9 GB | [culturerevolt](https://huggingface.co/culturerevolt/gemma-4-12b-heretic-abliterated-GGUF) |
| `qwen3.8-27b-abl` | Desktop | `UD-Q4_K_XL` | 16.2 GB | [huihui-ai](https://huggingface.co/huihui-ai/Huihui-Qwen3.8-27B-abliterated-GGUF) |
| `gemma4-31b-heretic` | Desktop | `Q4_K_M` | 17.4 GB | [llmfan46](https://huggingface.co/llmfan46/gemma-4-31B-it-uncensored-heretic-v1-GGUF) |
| `qwen4-35b-a3b-abl` | Desktop+ | `UD-IQ4_XS` | 29.8 GB | [SC117](https://huggingface.co/SC117/Qwen4-35B-A3B-abliterated-UD-GGUF) |
| `qwen3.5-122b-heretic` | Workstation | `IQ4_XS` | 61.5 GB | [mradermacher](https://huggingface.co/mradermacher/Qwen3.5-122B-A10B-heretic-v2-GGUF) |
| `gpt-oss-120b-abl` | Workstation | `MXFP4_MOE` | 59.0 GB | [mradermacher](https://huggingface.co/mradermacher/gpt-oss-120b-abliterated-i1-GGUF) |
