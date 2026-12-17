[Home](../README.md) · **Models & Benchmarks** · [Selection Plan](PLAN.md) · [Usage](USAGE.md)

# Models & Benchmarks

## Pick by Task & Rig

| Task | Single GPU (8–12 GB) | Rig 1 — 6× RTX 3070 Ti (48 GB) | Rig 2 — 6× RTX 3080 Ti (72 GB) |
| --- | --- | --- | --- |
| **Coding & Agents** | **Qwopus3.5 9B v2** *(Opus distill)* | **Qwen4 35B-A3B** *(fast)* / **Qwen3.8 27B** *(dense)* | **Qwen3.5 122B-A10B** *(hard bugs, 100% VRAM)* |
| **Vision (Screenshots / Photos)** | **Qwopus3.5 9B v2** / **GLM-OCR** | **Qwen4 35B-A3B** / **Qwen3.8 27B** *(with `mmproj`)* | **Gemma 4 31B** *(with `mmproj`)* |
| **Writing & Roleplay** | Gemma 4 12B | **Gemma 4 31B** *(100% VRAM)* | **Gemma 4 31B** / **Qwen3.5 122B** |
| **Math & STEM** | Qwopus3.5 9B v2 | **Qwen3.8 27B** | **Qwen3.5 122B-A10B** |
| **Long Context** | Gemma 4 12B *(256K)* | **Qwen4 35B-A3B** *(1M)* | **Qwen4 35B-A3B** *(1M)* |
| **Top-Elo Image Gen & Edit (2K + RGBA)** | **Qwen-Image 2.1 Turbo** *(~1045 Elo)* | **Qwen-Image 2.1 Turbo** *(1× 3070 Ti)* | **Qwen-Image 2.1 Turbo** *(1× 3080 Ti)* |
| **Fast Photoreal Image Gen** | **Z-Image-Turbo** *(8 GB, 8 steps)* | **Z-Image-Turbo** *(up to 6 parallel workers)* | **FLUX.2 Klein 9B** *(1× 3080 Ti, 4 steps)* |
| **Video + Synced Stereo Audio** | — | — | **LTX-2.3 22B Distilled 1.1** *(1× 3080 Ti, 8 steps)* |
| **PDF / Table / Formula OCR** | **GLM-OCR** *(94.62 OmniDocBench)* | **GLM-OCR** *(1 card)* | **GLM-OCR** *(1 card)* |
| **Speech-to-Text (STT)** | **Whisper large-v3-turbo** *(99 langs)* | **Whisper large-v3-turbo** *(1 card)* | **Whisper large-v3-turbo** *(1 card)* |
| **Text-to-Speech (TTS)** | **Kokoro-82M** / **Qwen3-TTS 0.6B** | **Kokoro-82M** / **Qwen3-TTS 0.6B** | **Kokoro-82M** / **Qwen3-TTS 0.6B** |
| **Offline Two-Stage RAG** | **Qwen3-Embedding 4B** + **Qwen3-Reranker 4B** | Same *(~4.6 GB total)* | Same *(~4.6 GB total)* |
| **Music & Vocals** | **ACE-Step 1.5** *(MIT, <4 GB VRAM)* | **ACE-Step 1.5** | **ACE-Step 1.5** |

## Key Benchmarks (Dec 2026)

Base-model reference scores. Abliteration + Q4 quantization typically costs ~1–2 points.

| Model | Params | Context | MMLU-Pro | LiveCodeBench | SWE-bench V | GPQA / HE |
| --- | --- | --- | :---: | :---: | :---: | :---: |
| *Frontier Cloud (Claude / GPT / Gemini)* | *Closed API* | *200K–1M+* | *~89–92%* | *~85–90%* | *~85–86%+* | *~90%+* |
| **Qwen3.5 122B-A10B** | 10B / 122B MoE | 256K | 86.7% | 78.9% | 72.4% | 86.6% GPQA / 92.7% HE |
| **Qwen4 35B-A3B** | 3B / 35B MoE | 1M | 84.9% | 78.0% | 74.8–77.6% | 86.9% GPQA |
| **Qwen3.8 27B** | 27B Dense | 256K | 85.5% | 90.3% | 77.2% | 89.2% GPQA / 97.0% HE |
| **Gemma 4 31B** | 30.7B Dense | 256K | 85.2% | 80.0% | 52.0% | 84.3% GPQA / 82.7% HE |
| **Qwopus3.5 9B v2** *(Opus distill)* | 9B Dense | 256K | 82.5%+ | Improved | ~56% | **~87.8% HE** (+4.8% vs stock) |
| **Gemma 4 12B** | 12B Dense | 256K | 77.2% | 72.0% | — | 78.8% GPQA |

**Non-LLM Benchmarks:**
- **Image:** `Qwen-Image 2.1 Turbo` (~1045 AA Image Arena Elo, native 2K + RGBA + 16-ref edit) · `Z-Image-Turbo` (~937 Elo, 8 steps) · `FLUX.2 Klein 9B` (~929 Elo, 4 steps).
- **Video:** `LTX-2.3 22B Distilled 1.1` (~87%+ VBench++, only open model with single-pass synced stereo audio + video).
- **OCR:** `GLM-OCR` (`94.62` OmniDocBench v1.5, official `ggml-org` GGUF).
- **RAG:** `Qwen3-Embedding-4B` (32K ctx, near-8B MTEB) + `Qwen3-Reranker-4B` (`69.76` MTEB-R Eng v2, `81.20` Code — beats 8B on English at half the VRAM).

## Drive Catalog (~200.9 GB of 231 GB, 25 Entries)

| Folder (`models/`) | Tier | Format / Quant | Size | Source |
| --- | --- | --- | ---: | --- |
| `qwen3.5-4b-abl` | `single-gpu` | `Q4_K_M` | 2.5 GB | [mradermacher](https://huggingface.co/mradermacher/Huihui-Qwen3.5-4B-abliterated-GGUF) |
| `qwopus3.5-9b-v2` | `single-gpu` | `Q4_K_M` + `mmproj-BF16` | 6.1 GB | [Jackrong](https://huggingface.co/Jackrong/Qwen3.5-9B-Claude-4.6-Opus-Reasoning-Distilled-v2-GGUF) |
| `gemma4-12b-heretic` | `single-gpu` | `Q4_K_M` | 6.9 GB | [culturerevolt](https://huggingface.co/culturerevolt/gemma-4-12b-heretic-abliterated-GGUF) |
| `qwen3.8-27b-abl` | `rig-3070ti` | `UD-Q4_K_XL` + `mmproj-bf16` | 17.1 GB | [huihui-ai](https://huggingface.co/huihui-ai/Huihui-Qwen3.8-27B-abliterated-GGUF) |
| `gemma4-31b-heretic` | `rig-3070ti` | `Q4_K_M` + `mmproj-BF16` | 18.5 GB | [llmfan46](https://huggingface.co/llmfan46/gemma-4-31B-it-uncensored-heretic-v1-GGUF) |
| `qwen4-35b-a3b-abl` | `rig-3070ti` | `UD-IQ4_XS` + `mmproj-BF16` | 30.6 GB | [SC117](https://huggingface.co/SC117/Qwen4-35B-A3B-abliterated-UD-GGUF) |
| `qwen3.5-122b-heretic` | `rig-3080ti` | `IQ4_XS` | 61.5 GB | [mradermacher](https://huggingface.co/mradermacher/Qwen3.5-122B-A10B-heretic-v2-GGUF) |
| `qwen-image-2.1-turbo` | `image` | `Q4_K_M` GGUF | 3.9 GB | [unsloth](https://huggingface.co/unsloth/Qwen-Image-2.1-Turbo-GGUF) |
| `flux2-klein-9b` | `image` | `Q4_K_M` GGUF | 5.3 GB | [unsloth](https://huggingface.co/unsloth/FLUX.2-klein-9B-GGUF) |
| `z-image-turbo` | `image` | `Q4_K_M` GGUF | 3.6 GB | [unsloth](https://huggingface.co/unsloth/Z-Image-Turbo-GGUF) |
| `ltx-2.3-22b-distilled` | `video` | `Q3_K_M` + Video/Audio VAEs + Connector | 13.7 GB | [unsloth](https://huggingface.co/unsloth/LTX-2.3-GGUF) |
| `enc-qwen3-4b` | `encoders` | `Q4_K_M` (for Z-Image-Turbo) | 2.3 GB | [unsloth](https://huggingface.co/unsloth/Qwen3-4B-GGUF) |
| `enc-qwen3-8b` | `encoders` | `Q4_K_M` (for FLUX.2 Klein 9B) | 4.7 GB | [unsloth](https://huggingface.co/unsloth/Qwen3-8B-GGUF) |
| `enc-qwen3-vl-8b` | `encoders` | `Q4_K_M` (for Qwen-Image 2.1 Turbo) | 4.7 GB | [unsloth](https://huggingface.co/unsloth/Qwen3-VL-8B-Instruct-GGUF) |
| `enc-gemma3-12b` | `encoders` | `Q4_K_M` (for LTX-2.3 22B) | 6.8 GB | [unsloth](https://huggingface.co/unsloth/gemma-3-12b-it-qat-GGUF) |
| `vae-flux2` | `encoders` | `flux2-vae.safetensors` | 0.3 GB | [Comfy-Org](https://huggingface.co/Comfy-Org/flux2-dev) |
| `vae-zimage` | `encoders` | `ae.safetensors` | 0.3 GB | [Comfy-Org](https://huggingface.co/Comfy-Org/z_image_turbo) |
| `vae-qwen-image-2.1` | `encoders` | `qwen_image_2.1_vae_bf16.safetensors` | 0.6 GB | [Comfy-Org](https://huggingface.co/Comfy-Org/Qwen-Image-2.1) |
| `whisper-large-v3-turbo` | `voice` | `Q8_0` GGML | 0.8 GB | [ggerganov](https://huggingface.co/ggerganov/whisper.cpp) |
| `kokoro-82m-tts` | `voice` | Quantized ONNX + voices | 0.2 GB | [onnx-community](https://huggingface.co/onnx-community/Kokoro-82M-v1.0-ONNX) |
| `qwen3-tts-0.6b` | `voice` | `Q8_0` GGUF (base + customvoice) | 1.8 GB | [Serveurperso](https://huggingface.co/Serveurperso/Qwen3-TTS-GGUF) |
| `glm-ocr` | `utility` | `Q8_0` GGUF + `mmproj` | 1.3 GB | [ggml-org](https://huggingface.co/ggml-org/GLM-OCR-GGUF) |
| `qwen3-embedding-4b` | `utility` | `Q4_K_M` GGUF | 2.3 GB | [Qwen](https://huggingface.co/Qwen/Qwen3-Embedding-4B-GGUF) |
| `qwen3-reranker-4b` | `utility` | `Q4_K_M` GGUF | 2.3 GB | [mradermacher](https://huggingface.co/mradermacher/Qwen3-Reranker-4B-GGUF) |
| `ace-step-1.5` | `utility` | `Q5_K_M` GGUF | 2.8 GB | [Serveurperso](https://huggingface.co/Serveurperso/ACE-Step-1.5-GGUF) |
