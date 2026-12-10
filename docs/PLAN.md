[Home](../README.md) · [Models & Benchmarks](MODELS.md) · **Selection Plan** · [Usage](USAGE.md)

# Selection Plan

Curated in December 2026 from Hugging Face download/trending data and open-weight leaderboards.

## Abliterated vs. Stock

- **Qwen (3.5 / 3.8 / 4):** Abliterated (`huihui-ai`, `SC117`) — negligible quality loss.
- **Gemma 4:** Heretic builds (`llmfan46`, `culturerevolt`) — removes heavy refusals while keeping prose quality.
- **gpt-oss 120B:** Abliterated (`mradermacher`) — stock is heavily restricted.
- **Pure coding alternative:** Swap `qwen4-35b-a3b-abl` for stock [`unsloth/Qwen4-35B-A3B-GGUF`](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF) (`UD-IQ4_XS/*`, same 29.8 GB).

Avoid untested hype merges ("Turbo-Brilliance / 50x / NEO-MAX"). Stick to `huihui-ai`, `mradermacher`, `bartowski`, `unsloth`, and `llmfan46`.

## Hardware Tiers (~198.5 GB of 231 GB)

| Tier | Hardware | Models | Subtotal |
| --- | --- | --- | ---: |
| **Laptop** | 8–16 GB RAM | Qwen3.5 4B, Qwen3.5 9B, Gemma 4 12B | 14.6 GB |
| **Desktop** | 24–32 GB VRAM/RAM | Qwen3.8 27B, Gemma 4 31B, Qwen4 35B-A3B | 63.4 GB |
| **Workstation** | 64–96 GB RAM/VRAM | Qwen3.5 122B-A10B, gpt-oss 120B | 120.5 GB |

## NASA Tier (128–512 GB RAM / Multi-GPU)

Not included in `models.tsv` by default (too large to sit alongside the rest on a 250 GB drive):

| Model | Repo | Size |
| --- | --- | --- |
| **GLM-5.3-Flash** *(abliterated)* | [`huihui-ai/Huihui-GLM-5.3-Flash-abliterated-GGUF`](https://huggingface.co/huihui-ai/Huihui-GLM-5.3-Flash-abliterated-GGUF) | 95 GB *(IQ2)* / 186 GB *(Q4)* |
| **DeepSeek-V4-Flash** *(abliterated)* | [`huihui-ai/Huihui-DeepSeek-V4-Flash-abliterated-ds4-GGUF`](https://huggingface.co/huihui-ai/Huihui-DeepSeek-V4-Flash-abliterated-ds4-GGUF) | 93 GB *(Q2)* |
| **Qwen3.8-Flash-Next** *(abliterated)* | [`huihui-ai/Huihui-Qwen3.8-Flash-Next-abliterated-v2-GGUF`](https://huggingface.co/huihui-ai/Huihui-Qwen3.8-Flash-Next-abliterated-v2-GGUF) | 87 GB *(IQ4)* / 104 GB *(Q4)* |

To carry one, delete the two Workstation folders in `models/`, add a row to `models.tsv`, and re-run `START-DOWNLOAD.cmd`. A 1–2 TB USB SSD is a better fit for this tier.
