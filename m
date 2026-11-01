From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages: update hugging-face ecosystem
Date: Sun, 01 Nov 2026 23:31:01 +0000
Message-ID: <568954.c6565526115@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954#issuecomment-6565526115
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568954`
Commit: `aa9cda99501007d4fd35fe49c513750b8882380a`

---
### `x86_64-linux`

  ⏩ 4 packages marked as broken and skipped:

- openllm
- python313Packages.paddlex
- python314Packages.paddlex
- python313Packages.paddleocr

  ❌ 9 packages failed to build:

- cai
- python313Packages.tinygrad
- python313Packages.mmcv
- python313Packages.unsloth-zoo
- python313Packages.unsloth
- python314Packages.tinygrad
- python314Packages.unsloth-zoo
- python314Packages.unsloth
- python314Packages.mmcv

  ✅ 325 packages built:

- datatrove
- huggingface-cli
- comfyui
- maia3
- calibre
- docling
- litellm
- mokuro
- immich-machine-learning
- gpt-cli
- markitdown-mcp
- piper-tts
- markitdown
- pocket-tts
- minuspod
- docling-serve
- python313Packages.argilla
- python313Packages.accelerate
- python313Packages.banks
- hns
- alpaca
- owocr
- python313Packages.amd-quark
- python313Packages.comfyui-manager
- python313Packages.compressed-tensors
- python313Packages.ctranslate2
- python313Packages.curated-transformers
- python313Packages.cleanlab
- python313Packages.datasets
- python313Packages.datasets_3
- heretic
- python313Packages.deepsearch-toolkit
- python313Packages.diffusers
- music-assistant
- convertx
- python313Packages.cohere
- python313Packages.dm-sonnet
- python313Packages.daft
- python313Packages.docling-mcp
- python313Packages.docling-parse
- python313Packages.colbert-ai
- python313Packages.docling-ibm-models
- python313Packages.cltk
- python313Packages.effdet
- python313Packages.docling-jobkit
- python313Packages.evaluate
- python313Packages.executorch
- python313Packages.emmiai-noether
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.flash-linear-attention
- python313Packages.fastembed
- python313Packages.faster-whisper
- python313Packages.deepspeed
- python313Packages.gliner
- python313Packages.hf-xet
- python313Packages.huggingface-hub
- python313Packages.huggingface-hub_0
- frigate
- python313Packages.fireworks-ai
- python313Packages.argostranslate
- python313Packages.kernels
- python313Packages.guidance
- python313Packages.dspy
- python313Packages.heretic-llm
- python313Packages.kserve-storage
- python313Packages.langchain-fireworks
- python313Packages.langchain-mistralai
- python313Packages.kokoro
- python313Packages.lacuscore
- lacus
- python313Packages.docling-core
- python313Packages.langchain-huggingface
- python313Packages.libretranslate
- python313Packages.llama-cpp-python
- python313Packages.llama-index
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.lerobot
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.docling
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-cli
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-embeddings-ollama
- python313Packages.flyingsquid
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llguidance
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llm-gguf
- python313Packages.llm-sentence-transformers
- python313Packages.llmx
- python313Packages.llm-command-r
- python313Packages.maia3
- python313Packages.manga-ocr
- python313Packages.lm-eval
- python313Packages.lida
- python313Packages.manifest-ml
- python313Packages.mflux
- python313Packages.minari
- python313Packages.mistral-common
- python313Packages.mlx-lm
- python313Packages.markitdown
- python313Packages.open-clip-torch
- python313Packages.optimum
- python313Packages.optimum-onnx
- python313Packages.k-diffusion
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.pgmpy
- python313Packages.pocket-tts
- python313Packages.mmengine
- python313Packages.pyopenjtalk-plus
- python313Packages.pypasser
- python313Packages.pytorch-tokenizers
- python313Packages.sentence-transformers
- python313Packages.skorch
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-transformers
- python313Packages.speechbrain
- python313Packages.speechrecognition
- python313Packages.pyannote-audio
- python313Packages.stanza
- python313Packages.staticvectors
- python313Packages.kagglehub
- python313Packages.tami4edgeapi
- python313Packages.timm
- python313Packages.tokenizers
- python313Packages.torchao
- python313Packages.torchdata
- python313Packages.torchinfo
- libretranslate
- python313Packages.tensorflow-datasets
- minari
- python313Packages.litellm
- python313Packages.llama-cloud
- python313Packages.cleanvision
- python313Packages.llama-index-readers-database
- python313Packages.outlines-core
- python313Packages.clu
- newelle
- python313Packages.trl
- python313Packages.xgrammar
- python314Packages.accelerate
- python314Packages.argilla
- python314Packages.banks
- paperless-ngx
- python314Packages.cleanvision
- python314Packages.cohere
- python314Packages.colbert-ai
- python314Packages.comfyui-manager
- python314Packages.compressed-tensors
- python314Packages.ctranslate2
- python314Packages.curated-transformers
- python313Packages.whisperx
- python314Packages.datasets
- python313Packages.syne-tune
- python314Packages.datasets_3
- python314Packages.deepspeed
- python314Packages.diffusers
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python313Packages.torchtitan
- python314Packages.docling-ibm-models
- python314Packages.docling-parse
- python314Packages.argos-translate-files
- python313Packages.unstructured-inference
- python314Packages.docling-slim
- python314Packages.docling-serve
- python314Packages.effdet
- python314Packages.dspy
- python314Packages.earth2studio
- python314Packages.evaluate
- python314Packages.docling
- python314Packages.faster-whisper
- python314Packages.fastembed
- python314Packages.flash-linear-attention
- python314Packages.executorch
- python314Packages.gliner
- python314Packages.flyingsquid
- python314Packages.guidance
- python314Packages.hf-xet
- python314Packages.huggingface-hub
- python314Packages.huggingface-hub_0
- python314Packages.emmiai-noether
- python314Packages.k-diffusion
- python314Packages.heretic-llm
- python314Packages.kernels
- python314Packages.kagglehub
- python314Packages.cltk
- python314Packages.kserve-storage
- python314Packages.amd-quark
- python314Packages.langchain-fireworks
- python314Packages.lacuscore
- python314Packages.kokoro
- python314Packages.lida
- python314Packages.langchain-mistralai
- python314Packages.llama-cpp-python
- python314Packages.litellm
- python314Packages.llama-index-cli
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-database
- python314Packages.daft
- python314Packages.llama-index-readers-docling
- python314Packages.docling-mcp
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-readers-file
- python314Packages.libretranslate
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llguidance
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llm-command-r
- python313Packages.transformers
- python314Packages.llm-sentence-transformers
- python313Packages.xformers
- python314Packages.lm-eval
- python314Packages.llm-gguf
- python314Packages.manifest-ml
- python314Packages.maia3
- python314Packages.lerobot
- python314Packages.minari
- python314Packages.manga-ocr
- python314Packages.mflux
- python314Packages.mistral-common
- python314Packages.mlx-lm
- python314Packages.open-clip-torch
- python314Packages.optimum
- python314Packages.optimum-onnx
- python314Packages.llama-index-readers-json
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.pgmpy
- python314Packages.pocket-tts
- python314Packages.markitdown
- python314Packages.pyopenjtalk-plus
- python314Packages.llama-index
- python314Packages.pypasser
- python314Packages.pytorch-tokenizers
- python314Packages.sentence-transformers
- python314Packages.skorch
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-transformers
- python314Packages.speechrecognition
- python314Packages.llmx
- python314Packages.staticvectors
- python314Packages.pyannote-audio
- python314Packages.timm
- python314Packages.stanza
- python314Packages.tokenizers
- python314Packages.torchao
- python314Packages.speechbrain
- python314Packages.torchinfo
- python314Packages.torchdata
- python314Packages.transformers
- python314Packages.trl
- python314Packages.translatehtml
- python314Packages.unclecode-litellm
- python314Packages.torchtitan
- python314Packages.whisperx
- python314Packages.xformers
- python313Packages.argos-translate-files
- python314Packages.xgrammar
- python314Packages.tami4edgeapi
- rlama
- python314Packages.fireworks-ai
- shell-gpt
- python314Packages.outlines-core
- ramalama
- python313Packages.translatehtml
- python314Packages.mmengine
- wyoming-faster-whisper
- whisper-ctranslate2
- python314Packages.unstructured-inference
- wyoming-piper
- rclip
- unbook
- python314Packages.llama-index-readers-twitter
- python314Packages.docling-jobkit
- whisperx
- python313Packages.earth2studio
- python313Packages.outlines
- python313Packages.vllm
- tandoor-recipes
- tests.home-assistant-components.tami4
- python313Packages.unclecode-litellm
- unstructured-api
- python313Packages.torchrl
- python314Packages.argostranslate
- vllm
- python313Packages.kserve
- python313Packages.llama-index-vector-stores-qdrant
- python314Packages.llama-index-vector-stores-qdrant

---
### `aarch64-linux`

  ⏩ 3 packages marked as broken and skipped:

- openllm
- python313Packages.paddlex
- python314Packages.paddlex

  ❌ 5 packages failed to build:

- cai
- python313Packages.mmcv
- python313Packages.tinygrad
- python314Packages.tinygrad
- python314Packages.mmcv

  ✅ 306 packages built:

- datatrove
- gpt-cli
- huggingface-cli
- litellm
- minuspod
- libretranslate
- newelle
- piper-tts
- pocket-tts
- docling-serve
- music-assistant
- python313Packages.argilla
- python313Packages.accelerate
- python313Packages.banks
- python313Packages.cleanvision
- docling
- python313Packages.cltk
- python313Packages.colbert-ai
- python313Packages.comfyui-manager
- python313Packages.argostranslate
- python313Packages.compressed-tensors
- python313Packages.ctranslate2
- python313Packages.curated-transformers
- python313Packages.datasets
- python313Packages.datasets_3
- python313Packages.cohere
- python313Packages.deepsearch-toolkit
- heretic
- python313Packages.diffusers
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.deepspeed
- python313Packages.docling-jobkit
- python313Packages.docling-parse
- python313Packages.docling-serve
- convertx
- python313Packages.dspy
- python313Packages.effdet
- immich-machine-learning
- python313Packages.daft
- python313Packages.faster-whisper
- python313Packages.fireworks-ai
- python313Packages.flash-linear-attention
- python313Packages.docling-mcp
- python313Packages.gliner
- python313Packages.emmiai-noether
- maia3
- python313Packages.flyingsquid
- python313Packages.heretic-llm
- python313Packages.guidance
- python313Packages.hf-xet
- python313Packages.huggingface-hub
- python313Packages.huggingface-hub_0
- python313Packages.k-diffusion
- minari
- python313Packages.kserve-storage
- python313Packages.langchain-fireworks
- python313Packages.langchain-huggingface
- python313Packages.langchain-mistralai
- python313Packages.kernels
- python313Packages.kokoro
- python313Packages.evaluate
- python313Packages.lida
- python313Packages.llama-cloud
- python313Packages.llama-cpp-python
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.docling
- comfyui
- python313Packages.argos-translate-files
- python313Packages.litellm
- python313Packages.lerobot
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-file
- hns
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llguidance
- python313Packages.llm-command-r
- python313Packages.llm-gguf
- python313Packages.earth2studio
- python313Packages.llmx
- python313Packages.lm-eval
- python313Packages.libretranslate
- python313Packages.maia3
- alpaca
- python313Packages.manga-ocr
- calibre
- python313Packages.kagglehub
- python313Packages.minari
- python313Packages.lacuscore
- python313Packages.llama-index-embeddings-ollama
- python313Packages.open-clip-torch
- python313Packages.optimum
- python313Packages.optimum-onnx
- python313Packages.mlx-lm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.outlines-core
- python313Packages.pocket-tts
- python313Packages.pgmpy
- python313Packages.pyannote-audio
- python313Packages.pytorch-tokenizers
- python313Packages.pyopenjtalk-plus
- python313Packages.skorch
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-transformers
- python313Packages.mflux
- python313Packages.speechbrain
- python313Packages.stanza
- python313Packages.staticvectors
- frigate
- python313Packages.mistral-common
- python313Packages.timm
- python313Packages.mmengine
- python313Packages.tokenizers
- python313Packages.sentence-transformers
- python313Packages.torchdata
- python313Packages.torchinfo
- python313Packages.transformers
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.speechrecognition
- lacus
- python313Packages.unclecode-litellm
- python313Packages.xgrammar
- python314Packages.accelerate
- python313Packages.torchtitan
- python314Packages.argilla
- python313Packages.pypasser
- python313Packages.syne-tune
- mokuro
- python314Packages.cleanvision
- python314Packages.cohere
- python314Packages.colbert-ai
- python314Packages.comfyui-manager
- python313Packages.llama-index-embeddings-openai
- python314Packages.ctranslate2
- python314Packages.curated-transformers
- python314Packages.banks
- python314Packages.datasets
- python314Packages.datasets_3
- python314Packages.amd-quark
- python314Packages.deepspeed
- python314Packages.compressed-tensors
- python314Packages.diffusers
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.deepsearch-toolkit
- python313Packages.whisperx
- python313Packages.llama-index-readers-twitter
- python314Packages.docling-parse
- python313Packages.xformers
- python314Packages.docling-mcp
- python313Packages.tami4edgeapi
- python314Packages.cltk
- python314Packages.docling-slim
- python314Packages.evaluate
- python314Packages.faster-whisper
- python314Packages.dspy
- python314Packages.flash-linear-attention
- python314Packages.docling-jobkit
- python314Packages.gliner
- python314Packages.docling
- python314Packages.earth2studio
- python314Packages.hf-xet
- python314Packages.huggingface-hub
- python314Packages.huggingface-hub_0
- python314Packages.guidance
- python314Packages.effdet
- python314Packages.kagglehub
- python314Packages.emmiai-noether
- python314Packages.kserve-storage
- python314Packages.k-diffusion
- python314Packages.langchain-fireworks
- python314Packages.lacuscore
- python314Packages.flyingsquid
- python314Packages.langchain-mistralai
- python314Packages.kokoro
- python314Packages.docling-serve
- python314Packages.argostranslate
- python314Packages.kernels
- python314Packages.llama-cpp-python
- python314Packages.lida
- python314Packages.argos-translate-files
- python314Packages.llama-index-cli
- python314Packages.fireworks-ai
- python314Packages.libretranslate
- python314Packages.litellm
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-google
- python314Packages.llguidance
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llmx
- python314Packages.llm-command-r
- python314Packages.llm-gguf
- python314Packages.maia3
- python314Packages.lm-eval
- python314Packages.heretic-llm
- python314Packages.mflux
- python314Packages.manga-ocr
- python314Packages.mistral-common
- python314Packages.mlx-lm
- markitdown-mcp
- python314Packages.lerobot
- python314Packages.optimum
- python314Packages.optimum-onnx
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.open-clip-torch
- python314Packages.pocket-tts
- python314Packages.pyannote-audio
- python314Packages.pyopenjtalk-plus
- python314Packages.pgmpy
- python314Packages.minari
- python314Packages.pypasser
- python314Packages.pytorch-tokenizers
- python314Packages.skorch
- python314Packages.spacy-curated-transformers
- python314Packages.outlines-core
- python314Packages.speechbrain
- python314Packages.speechrecognition
- python314Packages.staticvectors
- python314Packages.tami4edgeapi
- python314Packages.stanza
- python314Packages.timm
- python314Packages.tokenizers
- python314Packages.torchdata
- python314Packages.torchinfo
- python314Packages.transformers
- python314Packages.translatehtml
- python314Packages.trl
- python314Packages.unclecode-litellm
- python314Packages.sentence-transformers
- python314Packages.xgrammar
- python314Packages.xformers
- rclip
- python314Packages.whisperx
- shell-gpt
- rlama
- python314Packages.mmengine
- ramalama
- python314Packages.torchtitan
- whisper-ctranslate2
- wyoming-faster-whisper
- wyoming-piper
- python314Packages.spacy-transformers
- whisperx
- python314Packages.llama-index
- owocr
- unbook
- python313Packages.llm-sentence-transformers
- tests.home-assistant-components.tami4
- tandoor-recipes
- python314Packages.daft
- python313Packages.cleanlab
- python314Packages.manifest-ml
- python313Packages.amd-quark
- python313Packages.outlines
- paperless-ngx
- python313Packages.docling-slim
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-vector-stores-qdrant
- python314Packages.langchain-huggingface
- python314Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python313Packages.manifest-ml

---
### `aarch64-darwin`

  ⏩ 4 packages marked as broken and skipped:

- openllm
- python313Packages.paddlex
- python313Packages.paddleocr
- python314Packages.paddlex

  ❌ 8 packages failed to build:

- cai
- python313Packages.flash-linear-attention
- python313Packages.tinygrad
- python313Packages.mmcv
- python314Packages.flash-linear-attention
- python314Packages.tinygrad
- python314Packages.mmcv
- unstructured-api

  ✅ 293 packages built:

- comfyui
- maia3
- hns
- minari
- heretic
- lacus
- python313Packages.cohere
- gpt-cli
- docling
- python313Packages.colbert-ai
- python313Packages.deepsearch-toolkit
- python313Packages.deepspeed
- python313Packages.diffusers
- piper-tts
- mokuro
- python313Packages.accelerate
- pocket-tts
- python313Packages.argilla
- python313Packages.docling
- python313Packages.docling-slim
- python313Packages.curated-transformers
- python313Packages.comfyui-manager
- python313Packages.banks
- python313Packages.effdet
- python313Packages.evaluate
- python313Packages.ctranslate2
- python313Packages.faster-whisper
- python313Packages.fastembed
- huggingface-cli
- python313Packages.datasets_3
- python313Packages.datasets
- python313Packages.compressed-tensors
- python313Packages.hf-xet
- python313Packages.huggingface-hub
- python313Packages.huggingface-hub_0
- python313Packages.docling-parse
- python313Packages.dspy
- python313Packages.cltk
- datatrove
- python313Packages.emmiai-noether
- python313Packages.kernels
- litellm
- python313Packages.earth2studio
- python313Packages.langchain-mistralai
- python313Packages.cleanvision
- python313Packages.docling-core
- python313Packages.kagglehub
- python313Packages.docling-ibm-models
- python313Packages.lerobot
- python313Packages.guidance
- python313Packages.llama-cpp-python
- python313Packages.kokoro
- python313Packages.flyingsquid
- python313Packages.litellm
- python313Packages.lacuscore
- python313Packages.k-diffusion
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.gliner
- python313Packages.llama-index-node-parser-docling
- python313Packages.langchain-fireworks
- python313Packages.fireworks-ai
- markitdown
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.docling-jobkit
- python313Packages.llguidance
- python313Packages.argostranslate
- markitdown-mcp
- python313Packages.llm-gguf
- python313Packages.daft
- python313Packages.llmx
- python313Packages.heretic-llm
- python313Packages.docling-mcp
- python313Packages.maia3
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.manga-ocr
- python313Packages.mflux
- python313Packages.mistral-common
- python313Packages.minari
- python313Packages.lm-eval
- python313Packages.llm-command-r
- libretranslate
- python313Packages.mlx-lm
- python313Packages.open-clip-torch
- python313Packages.optimum-onnx
- python313Packages.argos-translate-files
- python313Packages.llama-index
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.llama-index-readers-file
- python313Packages.pocket-tts
- python313Packages.pgmpy
- python313Packages.llama-index-readers-json
- python313Packages.pytorch-tokenizers
- python313Packages.amd-quark
- python313Packages.pyopenjtalk-plus
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-transformers
- python313Packages.skorch
- python313Packages.pyannote-audio
- python313Packages.stanza
- python313Packages.staticvectors
- python313Packages.speechbrain
- python313Packages.timm
- python313Packages.pypasser
- python313Packages.tokenizers
- python313Packages.torchdata
- python313Packages.outlines-core
- python313Packages.torchinfo
- python313Packages.transformers
- python313Packages.trl
- python313Packages.torchao
- python313Packages.unclecode-litellm
- python313Packages.translatehtml
- python313Packages.speechrecognition
- python313Packages.xgrammar
- python313Packages.xformers
- python313Packages.tami4edgeapi
- python313Packages.kserve-storage
- python313Packages.markitdown
- python313Packages.whisperx
- python313Packages.sentence-transformers
- python314Packages.cleanvision
- python313Packages.mmengine
- python314Packages.banks
- python314Packages.colbert-ai
- python314Packages.comfyui-manager
- python313Packages.unstructured-inference
- python314Packages.compressed-tensors
- python314Packages.curated-transformers
- python314Packages.argilla
- python314Packages.datasets
- python313Packages.llama-index-cli
- python314Packages.datasets_3
- python314Packages.deepsearch-toolkit
- python314Packages.docling
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python313Packages.llama-index-embeddings-openai
- python314Packages.ctranslate2
- python313Packages.llama-cloud
- python314Packages.accelerate
- python314Packages.diffusers
- python314Packages.docling-parse
- python314Packages.deepspeed
- python314Packages.cohere
- python314Packages.effdet
- python314Packages.evaluate
- python313Packages.llama-index-embeddings-ollama
- python314Packages.fastembed
- python314Packages.flyingsquid
- python314Packages.gliner
- python313Packages.optimum
- python314Packages.faster-whisper
- python314Packages.hf-xet
- python314Packages.guidance
- python314Packages.huggingface-hub
- python314Packages.huggingface-hub_0
- python314Packages.docling-jobkit
- python314Packages.kernels
- python314Packages.amd-quark
- python314Packages.cltk
- python314Packages.lacuscore
- python314Packages.heretic-llm
- python313Packages.llama-index-core
- python314Packages.kagglehub
- python314Packages.langchain-fireworks
- python314Packages.lerobot
- python314Packages.litellm
- python314Packages.llama-cpp-python
- python314Packages.kserve-storage
- python314Packages.dspy
- python314Packages.emmiai-noether
- python314Packages.earth2studio
- python314Packages.fireworks-ai
- python314Packages.libretranslate
- python313Packages.libretranslate
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.docling-slim
- python314Packages.llama-index
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llguidance
- python314Packages.langchain-mistralai
- python314Packages.llama-index-cli
- python314Packages.llm-command-r
- python314Packages.llmx
- python314Packages.llama-index-readers-s3
- python314Packages.maia3
- python314Packages.docling-mcp
- python314Packages.lm-eval
- python314Packages.manga-ocr
- python314Packages.mflux
- python314Packages.llm-gguf
- python314Packages.minari
- python314Packages.mistral-common
- python314Packages.mlx-lm
- python314Packages.markitdown
- python314Packages.open-clip-torch
- python314Packages.optimum
- python314Packages.argostranslate
- python313Packages.llama-index-readers-database
- python314Packages.optimum-onnx
- python314Packages.peft
- python314Packages.pgmpy
- python314Packages.pocket-tts
- python314Packages.kokoro
- python314Packages.pyopenjtalk-plus
- python314Packages.pyannote-audio
- python314Packages.pytorch-tokenizers
- python314Packages.pypasser
- python314Packages.skorch
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-transformers
- python314Packages.k-diffusion
- python314Packages.speechbrain
- python314Packages.stanza
- python314Packages.sentence-transformers
- python314Packages.staticvectors
- python314Packages.timm
- python314Packages.tami4edgeapi
- python314Packages.tokenizers
- python314Packages.torchdata
- python314Packages.torchinfo
- python314Packages.torchao
- python314Packages.transformers
- python314Packages.trl
- python314Packages.unclecode-litellm
- python314Packages.translatehtml
- python314Packages.peacasso
- python314Packages.unstructured-inference
- python314Packages.xgrammar
- python314Packages.speechrecognition
- python314Packages.outlines-core
- python314Packages.argos-translate-files
- rclip
- rlama
- python314Packages.whisperx
- whisper-ctranslate2
- whisperx
- wyoming-faster-whisper
- shell-gpt
- python314Packages.xformers
- wyoming-piper
- python314Packages.mmengine
- python314Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-readers-s3
- python314Packages.llama-index-core
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-embeddings-openai-like
- ramalama
- python313Packages.llama-index-vector-stores-qdrant
- tandoor-recipes
- python313Packages.manifest-ml
- python313Packages.llama-index-embeddings-huggingface
- python314Packages.daft
- python313Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python313Packages.outlines
- python313Packages.langchain-huggingface
- paperless-ngx
- python314Packages.llama-index-vector-stores-qdrant

---

Error logs: `x86_64-linux`

cai
<pre>
tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:2259: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._handle_events&#x27; was never awaited
    def __init__(self, name, parent):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:2259: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._stream_audio&#x27; was never awaited
    def __init__(self, name, parent):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mcp/test_mcp_util.py::test_get_all_function_tools - AttributeError: &#x27;Tool&#x27; object has no attribute &#x27;inputSchema&#x27;. Did you mean:...
================== 1 failed, 723 passed, 7 warnings in 19.35s ==================

Total CAI Session Cost: $0.000000</pre>

python313Packages.tinygrad
<pre>                    )._replication_pad(input, pad)
&gt;       return torch._C._nn.pad(input, pad, mode, value)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)

/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/nn/functional.py:5849: RuntimeError
=========================== short test summary info ============================
FAILED test/backend/test_ops.py::TestOps::test_clip - Exception: backward pass tensor 0 failed shape (5,):
Not equal to tolerance rtol=0.001, atol=0.0001

Mismatched elements: 2 / 5 (40%)
Mismatch at indices:
 [1]: 1.0 (ACTUAL), 0.0 (DESIRED)
 [3]: 1.0 (ACTUAL), 0.0 (DESIRED)
Max absolute difference among violations: 1.
Max relative difference among violations: inf
 ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
 DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)
FAILED test/backend/test_ops.py::TestOps::test_pad_replicate_mode - RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)
===== 2 failed, 4502 passed, 779 skipped, 33 xfailed in 277.79s (0:04:37) ======</pre>

python313Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.unsloth-zoo
<pre>Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Using checkPhaseThreadLimitHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/99jzcm0b4jgbnxx7idnix2gw4n89lzp3-unsloth_zoo-2026.8.13.tar.gz
source root is unsloth_zoo-2026.8.13
setting SOURCE_DATE_EPOCH to timestamp 1787239507 of file &quot;unsloth_zoo-2026.8.13/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/nn8y04b75gpbqcvbs24kzjcpmwwaz4k7-dont-require-unsloth.patch
patching file unsloth_zoo/__init__.py
Hunk #1 FAILED at 90.
Hunk #2 FAILED at 275.
2 out of 2 hunks FAILED -- saving rejects to file unsloth_zoo/__init__.py.rej</pre>

python314Packages.tinygrad
<pre>                    )._replication_pad(input, pad)
&gt;       return torch._C._nn.pad(input, pad, mode, value)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)

/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/nn/functional.py:5849: RuntimeError
=========================== short test summary info ============================
FAILED test/backend/test_ops.py::TestOps::test_clip - Exception: backward pass tensor 0 failed shape (5,):
Not equal to tolerance rtol=0.001, atol=0.0001

Mismatched elements: 2 / 5 (40%)
Mismatch at indices:
 [1]: 1.0 (ACTUAL), 0.0 (DESIRED)
 [3]: 1.0 (ACTUAL), 0.0 (DESIRED)
Max absolute difference among violations: 1.
Max relative difference among violations: inf
 ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
 DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)
FAILED test/backend/test_ops.py::TestOps::test_pad_replicate_mode - RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)
===== 2 failed, 4502 passed, 779 skipped, 33 xfailed in 279.67s (0:04:39) ======</pre>

python314Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

Error logs: `aarch64-linux`

cai
<pre>
tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/lib/python3.14/unittest/mock.py:2259: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._handle_events&#x27; was never awaited
    def __init__(self, name, parent):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/lib/python3.14/unittest/mock.py:2259: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._stream_audio&#x27; was never awaited
    def __init__(self, name, parent):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mcp/test_mcp_util.py::test_get_all_function_tools - AttributeError: &#x27;Tool&#x27; object has no attribute &#x27;inputSchema&#x27;. Did you mean:...
================== 1 failed, 723 passed, 7 warnings in 14.36s ==================

Total CAI Session Cost: $0.000000</pre>

python313Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/m43id6iqqzdpzpfiwa0b9kxa6k00yyhf-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/m43id6iqqzdpzpfiwa0b9kxa6k00yyhf-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.tinygrad
<pre>Max relative difference among violations: 55.527218
 ACTUAL: array([[[  3.891072,  -2.967089,  -1.403649,  -3.988372,   0.514269,
          -0.538314,   0.986271,   3.285102,  -0.532571],
        [ -2.863073,   6.235785,  -2.55719 ,   3.417988, -10.870591,...
 DESIRED: array([[[ 3.812071, -2.086194, -2.628685, -3.167144,  0.582864,
          1.535031, -0.157989,  3.75958 ,  0.719081],
        [-4.865556,  0.752764, -1.456572,  8.276337, -5.861932,...
FAILED test/backend/test_ops.py::TestOps::test_clip - Exception: backward pass tensor 0 failed shape (5,):
Not equal to tolerance rtol=0.001, atol=0.0001

Mismatched elements: 2 / 5 (40%)
Mismatch at indices:
 [1]: 1.0 (ACTUAL), 0.0 (DESIRED)
 [3]: 1.0 (ACTUAL), 0.0 (DESIRED)
Max absolute difference among violations: 1.
Max relative difference among violations: inf
 ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
 DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)
FAILED test/backend/test_ops.py::TestOps::test_pad_replicate_mode - RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)
===== 3 failed, 4451 passed, 774 skipped, 33 xfailed in 140.26s (0:02:20) ======</pre>

python314Packages.tinygrad
<pre>Max relative difference among violations: 55.527218
 ACTUAL: array([[[  3.891072,  -2.967089,  -1.403649,  -3.988372,   0.514269,
          -0.538314,   0.986271,   3.285102,  -0.532571],
        [ -2.863073,   6.235785,  -2.55719 ,   3.417988, -10.870591,...
 DESIRED: array([[[ 3.812071, -2.086194, -2.628685, -3.167144,  0.582864,
          1.535031, -0.157989,  3.75958 ,  0.719081],
        [-4.865556,  0.752764, -1.456572,  8.276337, -5.861932,...
FAILED test/backend/test_ops.py::TestOps::test_clip - Exception: backward pass tensor 0 failed shape (5,):
Not equal to tolerance rtol=0.001, atol=0.0001

Mismatched elements: 2 / 5 (40%)
Mismatch at indices:
 [1]: 1.0 (ACTUAL), 0.0 (DESIRED)
 [3]: 1.0 (ACTUAL), 0.0 (DESIRED)
Max absolute difference among violations: 1.
Max relative difference among violations: inf
 ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
 DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)
FAILED test/backend/test_ops.py::TestOps::test_pad_replicate_mode - RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)
===== 3 failed, 4451 passed, 774 skipped, 33 xfailed in 130.32s (0:02:10) ======</pre>

python314Packages.mmcv
<pre>/nix/store/6vzxraj96gh2sw1vjhhfwdf9dqmc5qqp-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/include/c10/util/TypeIndex.h:56:25: error: ‘const std::string_view’ {aka ‘const class std::basic_string_view&lt;char&gt;’} has no member named ‘starts_with’ [-Wtemplate-body]
   56 |   static_assert(fun_sig.starts_with(prefix));
      |                         ^~~~~~~~~~~
/nix/store/6vzxraj96gh2sw1vjhhfwdf9dqmc5qqp-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/include/c10/util/TypeIndex.h:57:25: error: ‘const std::string_view’ {aka ‘const class std::basic_string_view&lt;char&gt;’} has no member named ‘ends_with’ [-Wtemplate-body]
   57 |   static_assert(fun_sig.ends_with(suffix));
      |                         ^~~~~~~~~
/nix/store/6vzxraj96gh2sw1vjhhfwdf9dqmc5qqp-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/include/c10/core/TensorImpl.h: At global scope:
/nix/store/6vzxraj96gh2sw1vjhhfwdf9dqmc5qqp-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/include/c10/core/TensorImpl.h:2952:27: warning: default member initializers for bit-fields only available with ‘-std=c++20’ or ‘-std=gnu++20’ [-Wc++20-extensions]
 2952 |   bool is_contiguous_ : 1 = true;
      |                           ^
/nix/store/6vzxraj96gh2sw1vjhhfwdf9dqmc5qqp-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/include/c10/core/TensorImpl.h:2955:41: warning: default member initializers for bit-fields only available with ‘-std=c++20’ or ‘-std=gnu++20’ [-Wc++20-extensions]
 2955 |   bool storage_access_should_throw_ : 1 = false;
      |                                         ^
/nix/store/6vzxraj96gh2sw1vjhhfwdf9dqmc5qqp-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/include/c10/core/TensorImpl.h:2961:30: warning: default member initializers for bit-fields only available with ‘-std=c++20’ or ‘-std=gnu++20’ [-Wc++20-extensions]
 2961 |   bool is_channels_last_ : 1 = false;
      |                              ^
/nix/store/6vzxraj96gh2sw1vjhhfwdf9dqmc5qqp-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/include/c10/core/TensorImpl.h:2965:41: warning: default member initializers for bit-fields only available with ‘-std=c++20’ or ‘-std=gnu++20’ [-Wc++20-extensions]
 2965 |   bool is_channels_last_contiguous_ : 1 = false;
      |                                         ^
/</pre>

---
WARNING: Some logs were not included in this report: there were too many.
