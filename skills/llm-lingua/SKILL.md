---
name: llm-lingua
description: Use when the user wants to compress a long prompt, document, or context before sending it to an LLM to cut tokens/cost while preserving meaning. Wraps Microsoft's LLMLingua Python library (pip install llmlingua) for prompt compression.
risk: low
source: custom
---

# LLMLingua — Prompt Compression

`microsoft/LLMLingua` (https://github.com/microsoft/LLMLingua,
https://llmlingua.com) is a Python library that compresses long prompts —
can shrink them up to ~20x — while trying to preserve the information an
LLM needs, using a small auxiliary model to score and drop low-information
tokens.

It is a **library you call from code**, not an MCP server or a CLI you
install into Claude Code/Desktop directly. There is nothing to "register"
with the `claude` CLI.

## When to use

The user wants to shrink a long prompt/context (RAG chunks, long docs,
chat history) before it goes to an LLM, to reduce tokens or fit a context
window, and some loss of exact wording is acceptable.

## How

```bash
pip install llmlingua
```

```python
from llmlingua import PromptCompressor

compressor = PromptCompressor()  # defaults to a small auxiliary model
result = compressor.compress_prompt(
    long_prompt,
    rate=0.5,            # keep ~50% of tokens; lower = more aggressive
    force_tokens=["\n"], # tokens to always keep, e.g. structure markers
)
print(result["compressed_prompt"])
print(result["ratio"], result["compressed_tokens"])
```

For long documents/RAG use `LongLLMLingua` mode (same package) instead of
the default prompt-level compressor — see the project README for the
question-aware variant.

## Notes

- Compression is lossy: verify the compressed prompt still contains what
  the downstream task needs before relying on it for anything precise
  (code, exact figures, legal/medical text).
- First run downloads an auxiliary model (small, but still a download) —
  mention that to the user before running it in a constrained environment.
