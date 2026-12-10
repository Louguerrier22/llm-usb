[Home](../README.md) · [Models & Benchmarks](MODELS.md) · [Selection Plan](PLAN.md) · **Usage**

# Usage

Formatted **exFAT** for Windows, macOS, and Linux. Plug into a **USB 3** port for faster loading.

## LM Studio

1. Open **My Models** → **Change Models Directory** → select `D:\models`.
2. Pick a model and click **Load**.

## llama.cpp

```powershell
# Interactive CLI
llama-cli -m D:\models\qwen3.8-27b-abl\Huihui-Qwen3.8-27B-abliterated-UD-Q4_K_XL.gguf -ngl 99 -c 8192

# Local OpenAI-compatible API server
llama-server -m D:\models\qwen3.8-27b-abl\Huihui-Qwen3.8-27B-abliterated-UD-Q4_K_XL.gguf -ngl 99 -c 8192 --port 8080
```

`-ngl 99` offloads all layers to GPU (lower if you run out of VRAM); `-c 8192` sets context length.

## Ollama

```dockerfile
# Modelfile
FROM D:\models\qwen3.5-9b-abl\Huihui-Qwen3.5-9B-abliterated.Q4_K_M.gguf
```
```powershell
ollama create qwen3.5-9b-abl -f Modelfile
ollama run qwen3.5-9b-abl
```

> [!NOTE]
> `ollama create` copies weights to your main drive. Use **LM Studio** or **llama.cpp** to run directly off the USB.

## Notes

- **Multi-part models** (`*-00001-of-00002.gguf`): point LM Studio or `llama.cpp` at part 1 (`00001`); the rest load automatically.
- **Load times:** Standard flash drives read at ~20–100 MB/s, so 60 GB models take a few minutes to load. Once in RAM/VRAM, inference runs at full speed.
