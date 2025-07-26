From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.transformers: 4.53.3 -> 4.54.0
Date: Sat, 26 Jul 2025 01:25:22 +0000
Message-ID: <428429.c3120919339@nixpkgs.nixlore.dev>
In-Reply-To: <428429@nixpkgs.nixlore.dev>
References: <428429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428429#issuecomment-3120919339
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428429`
Commit: `f2e592993452bc52e94192c7772f2200f56cf309`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 682 packages built:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- alpaca
- datatrove
- datatrove.dist
- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- exo
- exo.dist
- frigate
- gnome-frog
- gpt-cli
- gpt-cli.dist
- home-assistant-component-tests.anthropic
- immich-machine-learning
- immich-machine-learning.dist
- lacus
- lacus.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- litellm
- litellm.dist
- mlflow-server
- mlflow-server.dist
- mokuro
- mokuro.dist
- newelle
- open-interpreter (python313Packages.open-interpreter)
- open-interpreter.dist (python313Packages.open-interpreter.dist)
- open-webui
- open-webui.dist
- owocr
- owocr.dist
- pentestgpt
- pentestgpt.dist
- private-gpt
- private-gpt.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.anthropic
- python312Packages.anthropic.dist
- python312Packages.argilla
- python312Packages.argilla.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.banks
- python312Packages.banks.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.cleanvision
- python312Packages.cleanvision.dist
- python312Packages.cohere
- python312Packages.cohere.dist
- python312Packages.colbert-ai
- python312Packages.colbert-ai.dist
- python312Packages.compressed-tensors
- python312Packages.compressed-tensors.dist
- python312Packages.ctranslate2
- python312Packages.ctranslate2.dist
- python312Packages.curated-transformers
- python312Packages.curated-transformers.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.datasets
- python312Packages.datasets.dist
- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.diffusers
- python312Packages.diffusers.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.docling
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python312Packages.effdet
- python312Packages.effdet.dist
- python312Packages.evaluate
- python312Packages.evaluate.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.gliner
- python312Packages.gliner.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.guidance
- python312Packages.guidance.dist
- python312Packages.huggingface-hub
- python312Packages.huggingface-hub.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.jupysql
- python312Packages.jupysql-plugin
- python312Packages.jupysql-plugin.dist
- python312Packages.jupysql.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kernels
- python312Packages.kernels.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.litellm
- python312Packages.litellm.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-cpp-python
- python312Packages.llama-cpp-python.dist
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-agent-openai.dist
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-program-openai.dist
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-question-gen-openai.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.llguidance
- python312Packages.llguidance.dist
- python312Packages.llm-anthropic
- python312Packages.llm-anthropic.dist
- python312Packages.llm-command-r
- python312Packages.llm-command-r.dist
- python312Packages.llm-gguf
- python312Packages.llm-gguf.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.llmx
- python312Packages.llmx.dist
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.manga-ocr
- python312Packages.manga-ocr.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.open-interpreter
- python312Packages.open-interpreter.dist
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.outlines
- python312Packages.outlines-core
- python312Packages.outlines-core.dist
- python312Packages.outlines.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.paddlex
- python312Packages.paddlex.dist
- python312Packages.peacasso
- python312Packages.peacasso.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.ploomber-core
- python312Packages.ploomber-core.dist
- python312Packages.ploomber-extension
- python312Packages.ploomber-extension.dist
- python312Packages.posthog
- python312Packages.posthog.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.skorch
- python312Packages.skorch.dist
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.speechbrain
- python312Packages.speechbrain.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.staticvectors
- python312Packages.staticvectors.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.timm
- python312Packages.timm.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.tokenizers
- python312Packages.tokenizers.dist
- python312Packages.torchao
- python312Packages.torchao.dist
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.trl
- python312Packages.trl.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python312Packages.xgrammar
- python312Packages.xgrammar.dist
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.anthropic
- python313Packages.anthropic.dist
- python313Packages.argilla
- python313Packages.argilla.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.banks
- python313Packages.banks.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.cleanvision
- python313Packages.cleanvision.dist
- python313Packages.cohere
- python313Packages.cohere.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.compressed-tensors
- python313Packages.compressed-tensors.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.curated-transformers
- python313Packages.curated-transformers.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.datasets
- python313Packages.datasets.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.diffusers
- python313Packages.diffusers.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.effdet
- python313Packages.effdet.dist
- python313Packages.evaluate
- python313Packages.evaluate.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.guidance
- python313Packages.guidance.dist
- python313Packages.huggingface-hub
- python313Packages.huggingface-hub.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kernels
- python313Packages.kernels.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.litellm
- python313Packages.litellm.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-cpp-python
- python313Packages.llama-cpp-python.dist
- python313Packages.llama-index
- python313Packages.llama-index-agent-openai
- python313Packages.llama-index-agent-openai.dist
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-program-openai
- python313Packages.llama-index-program-openai.dist
- python313Packages.llama-index-question-gen-openai
- python313Packages.llama-index-question-gen-openai.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist
- python313Packages.llm-command-r
- python313Packages.llm-command-r.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optimum
- python313Packages.optimum.dist
- python313Packages.outlines
- python313Packages.outlines-core
- python313Packages.outlines-core.dist
- python313Packages.outlines.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.paddlex
- python313Packages.paddlex.dist
- python313Packages.peacasso
- python313Packages.peacasso.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python313Packages.ploomber-extension
- python313Packages.ploomber-extension.dist
- python313Packages.posthog
- python313Packages.posthog.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.staticvectors
- python313Packages.staticvectors.dist
- python313Packages.timm
- python313Packages.timm.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.tokenizers
- python313Packages.tokenizers.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchinfo
- python313Packages.torchinfo.dist
- python313Packages.transformers
- python313Packages.transformers.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- rclip
- rclip.dist
- rembg
- rembg.dist
- rlama
- seagoat
- seagoat.dist
- shell-gpt
- shell-gpt.dist
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---

Error logs: `x86_64-linux`

python312Packages.langchain-xai
<pre>1 snapshot failed.

------------------------------------------------ benchmark: 1 tests ------------------------------------------------
Name (time in ms)          Min       Max      Mean   StdDev    Median      IQR  Outliers     OPS  Rounds  Iterations
--------------------------------------------------------------------------------------------------------------------
test_init_time        464.2352  540.7523  508.1389  29.7974  515.2972  42.8603       2;0  1.9680       5           1
--------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
4.86s call     tests/unit_tests/test_chat_models_standard.py::TestXAIStandard::test_init_time
0.29s call     tests/unit_tests/test_chat_models.py::test_initialization
0.11s call     tests/unit_tests/test_chat_models.py::test_chat_xai_extra_kwargs
0.09s call     tests/unit_tests/test_chat_models.py::test_xai_model_param
0.07s call     tests/unit_tests/test_secrets.py::test_chat_xai_secrets
=========================== short test summary info ============================
FAILED tests/unit_tests/test_chat_models_standard.py::TestXAIStandard::test_serdes - AssertionError: assert [+ received] == [- snapshot]
=================== 1 failed, 23 passed, 2 warnings in 6.67s ===================</pre>

python312Packages.smolagents
<pre>==================================== ERRORS ====================================
_____________________ ERROR collecting tests/test_types.py _____________________
ImportError while importing test module '/build/source/tests/test_types.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gclk0nvp36gdc05v16ham4f86la5wnwi-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_types.py:21: in <module>
    from transformers.testing_utils import (
E   ImportError: cannot import name 'require_soundfile' from 'transformers.testing_utils' (/nix/store/gx1q9cm7xamxl59p6q4zbrkd14njdlzg-python3.12-transformers-4.54.0/lib/python3.12/site-packages/transformers/testing_utils.py)
=============================== warnings summary ===============================
tests/test_all_docs.py:107
  /build/source/tests/test_all_docs.py:107: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(100)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_types.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 37 deselected, 1 warning, 1 error in 6.21s ==================</pre>

vllm
<pre>  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/b7wyrfwww7r5sg3fawn341vgvjryhxrs-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/__init__.py", line 13, in <module>
    from vllm.engine.arg_utils import AsyncEngineArgs, EngineArgs
  File "/nix/store/b7wyrfwww7r5sg3fawn341vgvjryhxrs-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/engine/arg_utils.py", line 22, in <module>
    from vllm.config import (BlockSize, CacheConfig, CacheDType, CompilationConfig,
  File "/nix/store/b7wyrfwww7r5sg3fawn341vgvjryhxrs-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/config.py", line 43, in <module>
    from vllm.transformers_utils.config import (
  File "/nix/store/b7wyrfwww7r5sg3fawn341vgvjryhxrs-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/transformers_utils/config.py", line 33, in <module>
    from vllm.transformers_utils.configs import (ChatGLMConfig, Cohere2Config,
  File "/nix/store/b7wyrfwww7r5sg3fawn341vgvjryhxrs-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/transformers_utils/configs/__init__.py", line 28, in <module>
    from vllm.transformers_utils.configs.ovis import OvisConfig
  File "/nix/store/b7wyrfwww7r5sg3fawn341vgvjryhxrs-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/transformers_utils/configs/ovis.py", line 76, in <module>
    AutoConfig.register("aimv2", AIMv2Config)
  File "/nix/store/gx1q9cm7xamxl59p6q4zbrkd14njdlzg-python3.12-transformers-4.54.0/lib/python3.12/site-packages/transformers/models/auto/configuration_auto.py", line 1306, in register
    CONFIG_MAPPING.register(model_type, config, exist_ok=exist_ok)
  File "/nix/store/gx1q9cm7xamxl59p6q4zbrkd14njdlzg-python3.12-transformers-4.54.0/lib/python3.12/site-packages/transformers/models/auto/configuration_auto.py", line 993, in register
    raise ValueError(f"'{key}' is already used by a Transformers config, pick another name.")
ValueError: 'aimv2' is already used by a Transformers config, pick another name.</pre>

python313Packages.langchain-xai
<pre>1 snapshot failed.

------------------------------------------------ benchmark: 1 tests ------------------------------------------------
Name (time in ms)          Min       Max      Mean   StdDev    Median      IQR  Outliers     OPS  Rounds  Iterations
--------------------------------------------------------------------------------------------------------------------
test_init_time        412.2201  500.0367  446.4893  39.9324  421.9417  65.9453       1;0  2.2397       5           1
--------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
4.15s call     tests/unit_tests/test_chat_models_standard.py::TestXAIStandard::test_init_time
0.23s call     tests/unit_tests/test_chat_models.py::test_initialization
0.09s call     tests/unit_tests/test_chat_models.py::test_chat_xai_extra_kwargs
0.09s call     tests/unit_tests/test_chat_models.py::test_xai_model_param
0.05s call     tests/unit_tests/test_chat_models_standard.py::TestXAIStandard::test_standard_params
=========================== short test summary info ============================
FAILED tests/unit_tests/test_chat_models_standard.py::TestXAIStandard::test_serdes - AssertionError: assert [+ received] == [- snapshot]
=================== 1 failed, 23 passed, 2 warnings in 5.59s ===================</pre>

python313Packages.smolagents
<pre>==================================== ERRORS ====================================
_____________________ ERROR collecting tests/test_types.py _____________________
ImportError while importing test module '/build/source/tests/test_types.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_types.py:21: in <module>
    from transformers.testing_utils import (
E   ImportError: cannot import name 'require_soundfile' from 'transformers.testing_utils' (/nix/store/mzq12ncapkdmz96lq5471hq1b50nc9hn-python3.13-transformers-4.54.0/lib/python3.13/site-packages/transformers/testing_utils.py)
=============================== warnings summary ===============================
tests/test_all_docs.py:107
  /build/source/tests/test_all_docs.py:107: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(100)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_types.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 37 deselected, 1 warning, 1 error in 5.06s ==================</pre>
