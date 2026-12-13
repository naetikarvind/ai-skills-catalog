---
name: llama-cpp-local
description: Use when the user wants to build, run, or serve a local LLM via llama.cpp (ggml-org/llama.cpp) — offline inference, GGUF models, or an OpenAI-compatible local server. Covers building from source and starting llama-server; not an MCP server itself.
risk: medium
source: custom
---

# llama.cpp — Local LLM Inference

`ggml-org/llama.cpp` (https://github.com/ggml-org/llama.cpp) is a C/C++
inference engine for running LLMs locally (CPU, and GPU via CUDA/Metal/
Vulkan backends), using quantized GGUF model files. It is a build-from-
source engine, **not** a plug-and-play MCP server — there is no
`claude mcp add` step for the core project.

## When to use

The user wants to run a model fully offline/locally, needs an OpenAI-
compatible local HTTP endpoint for another tool to call, or is working
with GGUF-format models specifically.

## How

```bash
git clone https://github.com/ggml-org/llama.cpp.git
cd llama.cpp
cmake -B build          # add -DGGML_METAL=ON (Apple Silicon) / -DGGML_CUDA=ON as relevant
cmake --build build --config Release -j
```

Download a GGUF model (e.g. from Hugging Face), then run the
OpenAI-compatible HTTP server:

```bash
./build/bin/llama-server -m /path/to/model.gguf --port 8080
```

That server now accepts standard OpenAI-style `/v1/chat/completions`
requests on `localhost:8080` — point any OpenAI-compatible client at it.

## Notes

- Building takes real time/disk/CPU; don't kick off a build silently in
  the background without telling the user first.
- GPU acceleration flags vary by platform — check the project's own
  `docs/build.md` for the current flags rather than assuming last year's.
- This skill covers the engine itself. Turning `llama-server` into
  something Claude Code/Desktop can call as a *tool* (vs. just an HTTP
  endpoint you curl) would need a separate thin MCP wrapper, which is not
  included here.
