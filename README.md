# My Local AI Foundation

A local-first starting point for building your own AI model. This repository installs Ollama on **your own computer**, downloads a Qwen model, and creates a local Ollama model alias that you can customize later.

> **Important:** GitHub stores setup code, not multi-GB model weights. The model downloads directly to the machine where you run the setup script. GitHub Actions runners are temporary cloud machines, not permanent local training computers.

## Default model

- **Qwen3 8B** (qwen3:8b) — general-purpose local model for initial coding, reasoning, and research experiments.
- Optional larger model: **Qwen3 14B** (qwen3:14b) — use only if your computer has enough RAM/VRAM. Around 24 GB system RAM is a safer starting point, depending on context length and other workloads.

The default 8B model generally needs around 16 GB system RAM for a comfortable experience. Exact requirements vary by quantization, context length, OS, and GPU. A Vivo Y21 / 4 GB RAM phone is not suitable for running these models locally.

## 1. Install Ollama

Install Ollama from the official website: https://ollama.com/download

Open a new terminal after installation and check:

~~~bash
ollama --version
~~~

## 2. Download and create your local model

### Linux / macOS

~~~bash
chmod +x scripts/setup.sh
./scripts/setup.sh
~~~

### Windows PowerShell

~~~powershell
Set-ExecutionPolicy -Scope Process Bypass
.\scripts\setup.ps1
~~~

The scripts pull qwen3:8b and create a local Ollama model named my-ai from Modelfile.

## 3. Chat locally

~~~bash
ollama run my-ai
~~~

Ollama's local API is normally available at http://localhost:11434. Keep it bound to localhost unless you deliberately configure and secure remote access.

## 4. Customize identity later

Edit Modelfile and add your own SYSTEM instructions when you are ready. Then rebuild the local alias:

~~~bash
ollama create my-ai -f Modelfile
~~~

This changes runtime instructions; it does **not** erase knowledge encoded in pretrained weights.

## 5. Training is a separate step

Ollama is primarily for downloading and running models. Actual weight training/fine-tuning is a separate workflow, usually built with PyTorch, Transformers, and PEFT/TRL. A future training pipeline can fine-tune a legally usable base model, evaluate checkpoints, and package a compatible result for local inference.

Do not assume chatting updates model weights. Do not automatically promote a new checkpoint: evaluate it against fixed tests, retain the previous version, and require approval before replacing it.

## Project layout

~~~text
.
├── Modelfile
├── scripts/
│   ├── setup.sh
│   └── setup.ps1
└── README.md
~~~

## Model and licence notes

Check the model card and applicable licence before commercial use, redistribution, or training/distillation.

- Ollama: https://ollama.com/
- Qwen3 model library: https://ollama.com/library/qwen3
- Qwen documentation: https://qwen.readthedocs.io/

## Privacy and safety

This setup runs inference on your own machine. Prompts sent to local Ollama are processed by that local service, but external tools or APIs you later connect may transmit data to their providers. Never commit API keys, passwords, private datasets, or personal information to this public repository.
