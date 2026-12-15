"""Chat with the local model: python run.py [model.gguf] [prompt]"""
import os, sys
from llama_cpp import Llama

default = os.path.expanduser("~/models/Huihui-Qwen3.5-9B-abliterated.Q4_K_M.gguf")
path = sys.argv[1] if len(sys.argv) > 1 else default
prompt = " ".join(sys.argv[2:]) or "In two sentences, what is an abliterated language model?"

llm = Llama(model_path=path, n_ctx=4096, n_threads=os.cpu_count() or 4, verbose=False)
out = llm.create_chat_completion(messages=[{"role": "user", "content": prompt}], max_tokens=1500)
print(out["choices"][0]["message"]["content"])
