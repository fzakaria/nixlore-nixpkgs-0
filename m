From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.transformers: 4.54.0 -> 4.54.1
Date: Tue, 29 Jul 2025 23:11:41 +0000
Message-ID: <429446.c3134347046@nixpkgs.nixlore.dev>
In-Reply-To: <429446@nixpkgs.nixlore.dev>
References: <429446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429446#issuecomment-3134347046
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429446`
Commit: `aad33d4e97ee12ec352e6727107e1f5b7caa9b39`

---
### `x86_64-linux`

  :x: 30 packages failed to build:

- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.torchao
- python312Packages.torchao.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- seagoat
- seagoat.dist

  :white_check_mark: 672 packages built:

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
- owocr
- owocr.dist
- pentestgpt
- pentestgpt.dist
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
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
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
- python312Packages.smolagents
- python312Packages.smolagents.dist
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
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.trl
- python312Packages.trl.dist
- python312Packages.txtai
- python312Packages.txtai.dist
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
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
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
- python313Packages.llama-index-agent-openai
- python313Packages.llama-index-agent-openai.dist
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
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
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
- python313Packages.smolagents
- python313Packages.smolagents.dist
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
- python313Packages.torchinfo
- python313Packages.torchinfo.dist
- python313Packages.transformers
- python313Packages.transformers.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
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
- shell-gpt
- shell-gpt.dist
- tftui
- tftui.dist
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

python312Packages.torchao
<pre>test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_conv2d_binary2
test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_conv2d_binary2
  /nix/store/zmzn9r6i0gz0wyzjpyy25in6cwdhp110-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/fx/graph.py:1179: UserWarning: erase_node(batch_norm_1) on an already erased node
    warnings.warn(f"erase_node({to_erase}) on an already erased node")

test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_filter_conv2d_recipe
  /nix/store/div1jq1ckr3s0pmhd65gd8yyb25af7v6-python3.12-ao-0.11.0/lib/python3.12/site-packages/torchao/quantization/pt2e/quantizer/x86_inductor_quantizer.py:1325: UserWarning: The input of maxpool2d is not quantized, skip annotate maxpool2d with config QuantizationConfig(input_activation=QuantizationSpec(dtype=torch.uint8, observer_or_fake_quant_ctr=functools.partial(<class 'torchao.quantization.pt2e.observer.HistogramObserver'>, eps=0.000244140625){}, quant_min=0, quant_max=255, qscheme=torch.per_tensor_affine, ch_axis=None, is_dynamic=False), output_activation=QuantizationSpec(dtype=torch.uint8, observer_or_fake_quant_ctr=functools.partial(<class 'torchao.quantization.pt2e.observer.HistogramObserver'>, eps=0.000244140625){}, quant_min=0, quant_max=255, qscheme=torch.per_tensor_affine, ch_axis=None, is_dynamic=False), weight=QuantizationSpec(dtype=torch.int8, observer_or_fake_quant_ctr=functools.partial(<class 'torchao.quantization.pt2e.observer.PerChannelMinMaxObserver'>, eps=0.000244140625){}, quant_min=-128, quant_max=127, qscheme=torch.per_channel_symmetric, ch_axis=0, is_dynamic=False), bias=None, is_qat=False).
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_int8woqtensors_0_cpu - AssertionError: got sqnr: 46.06306457519531, expected: 35
assert tensor(-2.2474) > 35
 +  where tensor(-2.2474) = SQNR(tensor([[ 0.0022,  0.1769,  0.2873,  ..., -0.1738, -0.0993, -0.5718],\n        [-0.2717, -0.2267,  0.1019,  ..., -0.168...0907,  0.0244,  ..., -0.2656, -0.3896, -0.5586],\n        [-0.1391,  0.0821,  0.1959,  ..., -0.0922, -0.0563, -0.5795]]), tensor([[ 0.0851,  0.0207,  0.0532,  ...,  0.2843, -0.4432,  0.2593],\n        [-0.2480, -0.0336,  0.2468,  ...,  0.061...0841,  0.0582,  ...,  0.1545, -0.3383,  0.1369],\n        [ 0.2137, -0.4142,  0.3721,  ...,  0.3055, -0.5869, -0.2483]]))
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_int8woqtensors_2_cpu - FileNotFoundError: [Errno 2] No such file or directory: 'test.pth'
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_int4woqtensors_2_cpu - AssertionError: got sqnr: inf, expected: 20
assert tensor(-3.2656, dtype=torch.bfloat16) > 20
 +  where tensor(-3.2656, dtype=torch.bfloat16) = SQNR(tensor([[ 0.0038, -0.2266,  0.5195,  ..., -0.2734, -0.2197, -0.2295],\n        [-0.0938, -0.0212,  0.1719,  ..., -0.015... -0.3066, -0.1699],\n        [ 0.0189, -0.3945,  0.0840,  ..., -0.1016, -0.4922, -0.1221]],\n       dtype=torch.bfloat16), tensor([[ 0.0540,  0.0918, -0.2246,  ...,  0.1738,  0.1660, -0.0801],\n        [-0.0074, -0.0967, -0.4023,  ..., -0.032...  0.0884,  0.2070],\n        [-0.1680,  0.0527, -0.3281,  ...,  0.3574,  0.2832,  0.1338]],\n       dtype=torch.bfloat16))
FAILED test/prototype/test_spinquant.py::test_spinquant_no_quantization[cpu]
==== 4 failed, 643 passed, 2148 skipped, 211 warnings in 2207.48s (0:36:47) ====</pre>

vllm
<pre>  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/f8qz6mj8dmwmxbssqd8fnaw3plmlrxgq-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/__init__.py", line 13, in <module>
    from vllm.engine.arg_utils import AsyncEngineArgs, EngineArgs
  File "/nix/store/f8qz6mj8dmwmxbssqd8fnaw3plmlrxgq-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/engine/arg_utils.py", line 22, in <module>
    from vllm.config import (BlockSize, CacheConfig, CacheDType, CompilationConfig,
  File "/nix/store/f8qz6mj8dmwmxbssqd8fnaw3plmlrxgq-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/config.py", line 43, in <module>
    from vllm.transformers_utils.config import (
  File "/nix/store/f8qz6mj8dmwmxbssqd8fnaw3plmlrxgq-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/transformers_utils/config.py", line 33, in <module>
    from vllm.transformers_utils.configs import (ChatGLMConfig, Cohere2Config,
  File "/nix/store/f8qz6mj8dmwmxbssqd8fnaw3plmlrxgq-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/transformers_utils/configs/__init__.py", line 28, in <module>
    from vllm.transformers_utils.configs.ovis import OvisConfig
  File "/nix/store/f8qz6mj8dmwmxbssqd8fnaw3plmlrxgq-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/transformers_utils/configs/ovis.py", line 76, in <module>
    AutoConfig.register("aimv2", AIMv2Config)
  File "/nix/store/h6d77w7xdlpjppx4fm7y0pgfndbrzfp7-python3.12-transformers-4.54.1/lib/python3.12/site-packages/transformers/models/auto/configuration_auto.py", line 1306, in register
    CONFIG_MAPPING.register(model_type, config, exist_ok=exist_ok)
  File "/nix/store/h6d77w7xdlpjppx4fm7y0pgfndbrzfp7-python3.12-transformers-4.54.1/lib/python3.12/site-packages/transformers/models/auto/configuration_auto.py", line 993, in register
    raise ValueError(f"'{key}' is already used by a Transformers config, pick another name.")
ValueError: 'aimv2' is already used by a Transformers config, pick another name.</pre>

python313Packages.chromadb
<pre>chromadb/test/data_loader/test_data_loader.py: 16 warnings
chromadb/test/api/test_limit_offset.py: 300 warnings
  /build/source/chromadb/api/collection_configuration.py:50: DeprecationWarning: legacy embedding function config
    return load_collection_configuration_from_json(config_json_map)

chromadb/test/test_client.py::test_http_client[async_client]
chromadb/test/test_client.py::test_http_client_with_inconsistent_port_settings[async_client]
  /build/source/chromadb/test/test_client.py:49: DeprecationWarning: There is no current event loop
    cls = asyncio.get_event_loop().run_until_complete(

chromadb/test/ef/test_custom_ef.py::test_legacy_custom_ef
  /build/source/chromadb/test/ef/test_custom_ef.py:57: DeprecationWarning: The class LegacyCustomEmbeddingFunction does not implement __init__. This will be required in a future version.
    ef = LegacyCustomEmbeddingFunction()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR chromadb/test/test_client.py::test_ephemeral_client - ValueError: An instance of Chroma already exists for ephemeral with different settings
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 1 failures !!!!!!!!!!!!!
= 120 passed, 16 skipped, 1 xfailed, 834 warnings, 1 error in 144.21s (0:02:24) =</pre>

python313Packages.mmcv
<pre>    ...<11 lines>...
        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/npf3qpq8w7mk21l0af6jk5m62wk0nbcg-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py", line 2159, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...<2 lines>...
        # that failed to build but there isn't a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix='Error compiling objects for extension')
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/npf3qpq8w7mk21l0af6jk5m62wk0nbcg-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py", line 2522, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.torchao
<pre>    warnings.warn(f"erase_node({to_erase}) on an already erased node")

test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_flatten_recipe2
  /nix/store/npf3qpq8w7mk21l0af6jk5m62wk0nbcg-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/graph.py:1772: UserWarning: Node cls_token target cls_token cls_token of  does not reference an nn.Module, nn.Parameter, or buffer, which is what 'get_attr' Nodes typically target
    warnings.warn(

test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_set_module_name_and_module_type_with_mixed_configs
  /nix/store/j0mq37z0ki0q7a0zylxmdnsv206lyr67-python3.13-ao-0.11.0/lib/python3.13/site-packages/torchao/quantization/pt2e/quantizer/x86_inductor_quantizer.py:484: UserWarning: Mixed dynamic and static quantization config is not supported.
    warnings.warn(

test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_set_module_name_and_module_type_with_mixed_configs
  /nix/store/j0mq37z0ki0q7a0zylxmdnsv206lyr67-python3.13-ao-0.11.0/lib/python3.13/site-packages/torchao/quantization/pt2e/quantizer/x86_inductor_quantizer.py:383: UserWarning: Skip the quantization config for <class 'torch.nn.modules.linear.Linear'>.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_int4woqtensors_2_cpu - FileNotFoundError: [Errno 2] No such file or directory: 'test.pth'
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_int8woqtensors_0_cpu - AssertionError: False is not true
FAILED test/prototype/test_spinquant.py::test_spinquant_no_quantization[cpu]
==== 3 failed, 644 passed, 2148 skipped, 211 warnings in 2176.39s (0:36:16) ====</pre>
