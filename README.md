# Obliterated AI

Setup for running an **abliterated** language model locally.

Abliteration finds the direction in a model's activations that drives refusals and projects it out of the
weights, with no retraining. The result is an ordinary open-weights model that no longer refuses most prompts.
Quality can drop slightly. You are responsible for how you use it.

## Quick start

```bash
./setup.sh                      # venv + llama-cpp-python + ~5.6 GB model download
.venv/bin/python run.py "your prompt"
```

Default model: `Huihui-Qwen3.5-9B-abliterated` at Q4_K_M. Override with `MODEL_REPO`, `MODEL_FILE`, `MODEL_DIR`.

## Notes

- Tested CPU-only on 4 cores and 15 GB RAM: about 4 tokens/s.
- It is a reasoning model and emits a "Thinking Process" before answering, so use a large `max_tokens`.
- Needs network access to `huggingface.co`, `us.aws.cdn.hf.co` and `abetlen.github.io`.
