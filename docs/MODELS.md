[Home](../README.md) · **Models & Benchmarks** · [Selection Plan](PLAN.md) · [Usage](USAGE.md)

# Models & Benchmarks

## Pick by Task & Rig

| Task | Single GPU (8–12 GB) | Rig 1 — 6× RTX 3070 Ti (48 GB) | Rig 2 — 6× RTX 3080 Ti (72 GB) |
| --- | --- | --- | --- |
| **Coding & Agents** | Qwen3.5 9B | **Qwen4 35B-A3B** *(fast)* / **Qwen3.8 27B** *(dense)* | **Qwen3.5 122B-A10B** *(hard bugs, 100% VRAM)* |
| **Vision (Screenshots / Photos)** | GLM-OCR *(docs)* | **Qwen4 35B-A3B** / **Qwen3.8 27B** *(with `mmproj`)* | **Gemma 4 31B** *(with `mmproj`)* |
| **Writing & Roleplay** | Gemma 4 12B | **Gemma 4 31B** *(100% VRAM)* | **Gemma 4 31B** / **Qwen3.5 122B** |
| **Math & STEM** | Qwen3.5 9B | **Qwen3.8 27B** | **Qwen3.5 122B-A10B** |
| **Long Context** | Gemma 4 12B *(256K)* | **Qwen4 35B-A3B** *(1M)* | **Qwen4 35B-A3B** *(1M)* |
| **Photoreal Image Gen** | Z-Image-Turbo *(8 GB)* | **Z-Image-Turbo** *(1 card = 6 parallel workers)* | **FLUX.2 Klein 9B** *(1× 3080 Ti 12 GB)* |
| **Posters / Text / Image Edit** | Qwen-Image 2.1 Turbo | **Qwen-Image 2.1 Turbo** *(1× 3070 Ti)* | **Qwen-Image 2.1 Turbo** *(1× 3080 Ti)* |
| **Video Generation** | Wan 2.2 TI2V 5B *(tight)* | **Wan 2.2 TI2V 5B** *(1× 3070 Ti, Q4_K_M)* | **Wan 2.2 TI2V 5B** *(1× 3080 Ti 12 GB)* |
| **PDF / Table / Formula OCR** | **GLM-OCR** *(1.3 GB)* | **GLM-OCR** *(1 card)* | **GLM-OCR** *(1 card)* |
| **Speech-to-Text (STT)** | **Whisper large-v3-turbo** | **Whisper large-v3-turbo** *(1 card)* | **Whisper large-v3-turbo** *(1 card)* |
| **Text-to-Speech (TTS)** | **Kokoro-82M** / **Qwen3-TTS** | **Kokoro-82M** / **Qwen3-TTS** | **Kokoro-82M** / **Qwen3-TTS** |
| **Offline Search (RAG)** | **Qwen3-Embedding 4B** | **Qwen3-Embedding 4B** | **Qwen3-Embedding 4B** |
| **Music & Vocals** | **ACE-Step 1.5** | **ACE-Step 1.5** *(<4 GB VRAM)* | **ACE-Step 1.5** *(<4 GB VRAM)* |

- **Rig 1 + Rig 2 split:** Run **Qwen4 35B-A3B** + utility workers (image/voice/OCR/embeddings) on **Rig 1 (48 GB)** while **Rig 2 (72 GB)** holds **Qwen3.5 122B-A10B** resident in VRAM for heavy reasoning and debugging.

## LLM Benchmarks vs. Frontier Cloud

Base-model reference scores (Dec 2026). Abliteration + Q4 quantization typically costs ~1–2 points.

| Model | Params | Context | MMLU-Pro | LiveCodeBench | SWE-bench |
| --- | --- | --- | :---: | :---: | :---: |
| *Frontier Cloud (Claude / GPT / Gemini)* | *Closed API* | *200K–1M+* | *~89–92%* | *~85–90%* | *~85–86%+* |
| **Qwen3.5 122B-A10B** | 10B / 122B MoE | 256K | ~87%+ | ~81%+ | High |
| **Qwen4 35B-A3B** | 3B / 35B MoE | 1M | ~85–86% | ~80.4% | ~73.4% |
| **Qwen3.8 27B** | 27B Dense | 256K | ~86.1% | ~80.7% | ~62–77% |
| **Gemma 4 31B** | 30.7B Dense | 256K | ~85.2% | ~80.0% | Mid |
| **Gemma 4 12B** | 12B Dense | 256K | Mid-High | Solid | — |
| **Qwen3.5 9B** | 9B Dense | 256K | Mid-High | Strong for size | — |
| **Qwen3.5 4B** | 4B Dense | 256K | Entry | Basic | — |

## Drive Catalog (~167.5 GB of 231 GB)

| Folder (`models/`) | Tier | Quant / Format | Size | Source |
| --- | --- | --- | ---: | --- |
| `qwen3.5-4b-abl` | `single-gpu` | `Q4_K_M` | 2.5 GB | [mradermacher](https://huggingface.co/mradermacher/Huihui-Qwen3.5-4B-abliterated-GGUF) |
| `qwen3.5-9b-abl` | `single-gpu` | `Q4_K_M` | 5.2 GB | [mradermacher](https://huggingface.co/mradermacher/Huihui-Qwen3.5-9B-abliterated-GGUF) |
| `gemma4-12b-heretic` | `single-gpu` | `Q4_K_M` | 6.9 GB | [culturerevolt](https://huggingface.co/culturerevolt/gemma-4-12b-heretic-abliterated-GGUF) |
| `qwen3.8-27b-abl` | `rig-3070ti` | `UD-Q4_K_XL` + `mmproj-bf16` | 17.1 GB | [huihui-ai](https://huggingface.co/huihui-ai/Huihui-Qwen3.8-27B-abliterated-GGUF) |
| `gemma4-31b-heretic` | `rig-3070ti` | `Q4_K_M` + `mmproj-BF16` | 18.5 GB | [llmfan46](https://huggingface.co/llmfan46/gemma-4-31B-it-uncensored-heretic-v1-GGUF) |
| `qwen4-35b-a3b-abl` | `rig-3070ti` | `UD-IQ4_XS` + `mmproj-BF16` | 30.6 GB | [SC117](https://huggingface.co/SC117/Qwen4-35B-A3B-abliterated-UD-GGUF) |
| `qwen3.5-122b-heretic` | `rig-3080ti` | `IQ4_XS` | 61.5 GB | [mradermacher](https://huggingface.co/mradermacher/Qwen3.5-122B-A10B-heretic-v2-GGUF) |
| `flux2-klein-9b` | `image` | `Q4_K_M` GGUF | 5.3 GB | [unsloth](https://huggingface.co/unsloth/FLUX.2-klein-9B-GGUF) |
| `qwen-image-2.1-turbo` | `image` | `Q4_K_M` GGUF | 3.9 GB | [unsloth](https://huggingface.co/unsloth/Qwen-Image-2.1-Turbo-GGUF) |
| `z-image-turbo` | `image` | `Q4_K_M` GGUF | 3.6 GB | [unsloth](https://huggingface.co/unsloth/Z-Image-Turbo-GGUF) |
| `wan2.2-ti2v-5b` | `video` | `Q4_K_M` GGUF | 3.2 GB | [QuantStack](https://huggingface.co/QuantStack/Wan2.2-TI2V-5B-GGUF) |
| `whisper-large-v3-turbo` | `voice` | `Q8_0` GGML | 0.8 GB | [ggerganov](https://huggingface.co/ggerganov/whisper.cpp) |
| `kokoro-82m-tts` | `voice` | Quantized ONNX + voices | 0.2 GB | [onnx-community](https://huggingface.co/onnx-community/Kokoro-82M-v1.0-ONNX) |
| `qwen3-tts-0.6b` | `voice` | `Q8_0` GGUF (base + customvoice) | 1.8 GB | [Serveurperso](https://huggingface.co/Serveurperso/Qwen3-TTS-GGUF) |
| `glm-ocr` | `utility` | `Q8_0` GGUF + `mmproj` | 1.3 GB | [ggml-org](https://huggingface.co/ggml-org/GLM-OCR-GGUF) |
| `qwen3-embedding-4b` | `utility` | `Q4_K_M` GGUF | 2.3 GB | [Qwen](https://huggingface.co/Qwen/Qwen3-Embedding-4B-GGUF) |
| `ace-step-1.5` | `utility` | `Q5_K_M` GGUF | 2.8 GB | [Serveurperso](https://huggingface.co/Serveurperso/ACE-Step-1.5-GGUF) |
