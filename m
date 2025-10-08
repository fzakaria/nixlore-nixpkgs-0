From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openai: 1.101.0 -> 2.6.0
Date: Wed, 08 Oct 2025 19:41:39 +0000
Message-ID: <447050.c3382979154@nixpkgs.nixlore.dev>
In-Reply-To: <447050@nixpkgs.nixlore.dev>
References: <447050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447050#issuecomment-3382979154
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447050`
Commit: `a4f4b83dd7c1256e08d3d82f4b00d715717d96e1`

---
### `aarch64-darwin`

  :x: 197 packages failed to build:

- alpaca
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- lasuite-docs
- lasuite-docs.dist
- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.instructor
- python312Packages.instructor.dist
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
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
- python312Packages.llama-index.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.kserve
- python313Packages.kserve.dist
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
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python313Packages.llama-index.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- shell-gpt
- shell-gpt.dist

  :white_check_mark: 369 packages built:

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
- chatblade
- chatblade.dist
- checkov
- checkov.dist
- gpt-cli
- gpt-cli.dist
- lacus
- lacus.dist
- litellm
- litellm.dist
- llm
- mcp-nixos
- mcp-nixos.dist
- mealie
- mealie.dist
- openai (python313Packages.openai)
- openai.dist (python313Packages.openai.dist)
- oterm
- oterm.dist
- python312Packages.banks
- python312Packages.banks.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.fireworks-ai
- python312Packages.fireworks-ai.dist
- python312Packages.fnllm
- python312Packages.fnllm.dist
- python312Packages.jupysql
- python312Packages.jupysql-plugin
- python312Packages.jupysql-plugin.dist
- python312Packages.jupysql.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.litellm
- python312Packages.litellm.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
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
- python312Packages.llama-index-vector-stores-milvus
- python312Packages.llama-index-vector-stores-milvus.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.llm
- python312Packages.llm-anthropic
- python312Packages.llm-anthropic.dist
- python312Packages.llm-cmd
- python312Packages.llm-cmd.dist
- python312Packages.llm-command-r
- python312Packages.llm-command-r.dist
- python312Packages.llm-deepseek
- python312Packages.llm-deepseek.dist
- python312Packages.llm-docs
- python312Packages.llm-docs.dist
- python312Packages.llm-echo
- python312Packages.llm-echo.dist
- python312Packages.llm-fragments-github
- python312Packages.llm-fragments-github.dist
- python312Packages.llm-fragments-pypi
- python312Packages.llm-fragments-pypi.dist
- python312Packages.llm-fragments-reader
- python312Packages.llm-fragments-reader.dist
- python312Packages.llm-fragments-symbex
- python312Packages.llm-fragments-symbex.dist
- python312Packages.llm-gemini
- python312Packages.llm-gemini.dist
- python312Packages.llm-gguf
- python312Packages.llm-gguf.dist
- python312Packages.llm-git
- python312Packages.llm-git.dist
- python312Packages.llm-github-copilot
- python312Packages.llm-github-copilot.dist
- python312Packages.llm-grok
- python312Packages.llm-grok.dist
- python312Packages.llm-groq
- python312Packages.llm-groq.dist
- python312Packages.llm-hacker-news
- python312Packages.llm-hacker-news.dist
- python312Packages.llm-jq
- python312Packages.llm-jq.dist
- python312Packages.llm-llama-server
- python312Packages.llm-llama-server.dist
- python312Packages.llm-mistral
- python312Packages.llm-mistral.dist
- python312Packages.llm-ollama
- python312Packages.llm-ollama.dist
- python312Packages.llm-openai-plugin
- python312Packages.llm-openai-plugin.dist
- python312Packages.llm-openrouter
- python312Packages.llm-openrouter.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.llm-perplexity
- python312Packages.llm-perplexity.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.llm-templates-fabric
- python312Packages.llm-templates-fabric.dist
- python312Packages.llm-templates-github
- python312Packages.llm-templates-github.dist
- python312Packages.llm-tools-datasette
- python312Packages.llm-tools-datasette.dist
- python312Packages.llm-tools-quickjs
- python312Packages.llm-tools-quickjs.dist
- python312Packages.llm-tools-simpleeval
- python312Packages.llm-tools-simpleeval.dist
- python312Packages.llm-tools-sqlite
- python312Packages.llm-tools-sqlite.dist
- python312Packages.llm-venice
- python312Packages.llm-venice.dist
- python312Packages.llm-video-frames
- python312Packages.llm-video-frames.dist
- python312Packages.llm.dist
- python312Packages.llmx
- python312Packages.llmx.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.mistral-common
- python312Packages.mistral-common.dist
- python312Packages.openai
- python312Packages.openai.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.ploomber-core
- python312Packages.ploomber-core.dist
- python312Packages.ploomber-extension
- python312Packages.ploomber-extension.dist
- python312Packages.posthog
- python312Packages.posthog.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.sqlite-vec
- python312Packages.sqlite-vec.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python313Packages.banks
- python313Packages.banks.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.fnllm
- python313Packages.fnllm.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.litellm
- python313Packages.litellm.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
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
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.llm
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist
- python313Packages.llm-cmd
- python313Packages.llm-cmd.dist
- python313Packages.llm-command-r
- python313Packages.llm-command-r.dist
- python313Packages.llm-deepseek
- python313Packages.llm-deepseek.dist
- python313Packages.llm-docs
- python313Packages.llm-docs.dist
- python313Packages.llm-echo
- python313Packages.llm-echo.dist
- python313Packages.llm-fragments-github
- python313Packages.llm-fragments-github.dist
- python313Packages.llm-fragments-pypi
- python313Packages.llm-fragments-pypi.dist
- python313Packages.llm-fragments-reader
- python313Packages.llm-fragments-reader.dist
- python313Packages.llm-fragments-symbex
- python313Packages.llm-fragments-symbex.dist
- python313Packages.llm-gemini
- python313Packages.llm-gemini.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist
- python313Packages.llm-git
- python313Packages.llm-git.dist
- python313Packages.llm-github-copilot
- python313Packages.llm-github-copilot.dist
- python313Packages.llm-grok
- python313Packages.llm-grok.dist
- python313Packages.llm-groq
- python313Packages.llm-groq.dist
- python313Packages.llm-hacker-news
- python313Packages.llm-hacker-news.dist
- python313Packages.llm-jq
- python313Packages.llm-jq.dist
- python313Packages.llm-llama-server
- python313Packages.llm-llama-server.dist
- python313Packages.llm-mistral
- python313Packages.llm-mistral.dist
- python313Packages.llm-ollama
- python313Packages.llm-ollama.dist
- python313Packages.llm-openai-plugin
- python313Packages.llm-openai-plugin.dist
- python313Packages.llm-openrouter
- python313Packages.llm-openrouter.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.llm-perplexity
- python313Packages.llm-perplexity.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.llm-templates-fabric
- python313Packages.llm-templates-fabric.dist
- python313Packages.llm-templates-github
- python313Packages.llm-templates-github.dist
- python313Packages.llm-tools-datasette
- python313Packages.llm-tools-datasette.dist
- python313Packages.llm-tools-quickjs
- python313Packages.llm-tools-quickjs.dist
- python313Packages.llm-tools-simpleeval
- python313Packages.llm-tools-simpleeval.dist
- python313Packages.llm-tools-sqlite
- python313Packages.llm-tools-sqlite.dist
- python313Packages.llm-venice
- python313Packages.llm-venice.dist
- python313Packages.llm-video-frames
- python313Packages.llm-video-frames.dist
- python313Packages.llm.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mistral-common
- python313Packages.mistral-common.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python313Packages.ploomber-extension
- python313Packages.ploomber-extension.dist
- python313Packages.posthog
- python313Packages.posthog.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.sqlite-vec
- python313Packages.sqlite-vec.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- seagoat
- seagoat.dist
- shell-genie
- shell-genie.dist
- sploitscan
- sploitscan.dist
- tandoor-recipes
- textlsp
- textlsp.dist
- tftui
- tftui.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

lasuite-docs
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/7gi10vxid8yihq0xlvf2mpy8il2ffq7k-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/private/tmp/nix-build-lasuite-docs-3.6.0.drv-0/source/src/backend/impress/settings.py&quot;, line 915, in &lt;module&gt;
    class Production(Base):
    ...&lt;74 lines&gt;...
        }
  File &quot;/private/tmp/nix-build-lasuite-docs-3.6.0.drv-0/source/src/backend/impress/settings.py&quot;, line 930, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

python312Packages.instructor
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built instructor-1.10.0-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-python3.12-instructor-1.10.0.drv-0/source/dist /private/tmp/nix-build-python3.12-instructor-1.10.0.drv-0/source
Unpacking to: unpacked/instructor-1.10.0...OK
Repacking wheel as ./instructor-1.10.0-py3-none-any.whl...OK
/private/tmp/nix-build-python3.12-instructor-1.10.0.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for instructor-1.10.0-py3-none-any.whl
  - openai&lt;2.0.0,&gt;=1.70.0 not satisfied by version 2.2.0</pre>

python312Packages.llama-index-llms-openai
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built llama_index_llms_openai-0.5.6-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-python3.12-llama-index-llms-openai-0.5.6.drv-0/llama_index_llms_openai-0.5.6/dist /private/tmp/nix-build-python3.12-llama-index-llms-openai-0.5.6.drv-0/llama_index_llms_openai-0.5.6
Unpacking to: unpacked/llama_index_llms_openai-0.5.6...OK
Repacking wheel as ./llama_index_llms_openai-0.5.6-py3-none-any.whl...OK
/private/tmp/nix-build-python3.12-llama-index-llms-openai-0.5.6.drv-0/llama_index_llms_openai-0.5.6
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_llms_openai-0.5.6-py3-none-any.whl
  - openai&lt;2,&gt;=1.81.0 not satisfied by version 2.2.0</pre>

python312Packages.openai-agents
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built openai_agents-0.2.9-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openai_agents-0.2.9-py3-none-any.whl
  - openai&lt;2,&gt;=1.99.6 not satisfied by version 2.2.0</pre>

python313Packages.instructor
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built instructor-1.10.0-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-python3.13-instructor-1.10.0.drv-0/source/dist /private/tmp/nix-build-python3.13-instructor-1.10.0.drv-0/source
Unpacking to: unpacked/instructor-1.10.0...OK
Repacking wheel as ./instructor-1.10.0-py3-none-any.whl...OK
/private/tmp/nix-build-python3.13-instructor-1.10.0.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for instructor-1.10.0-py3-none-any.whl
  - openai&lt;2.0.0,&gt;=1.70.0 not satisfied by version 2.2.0</pre>

python313Packages.llama-index-llms-openai
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built llama_index_llms_openai-0.5.6-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-python3.13-llama-index-llms-openai-0.5.6.drv-0/llama_index_llms_openai-0.5.6/dist /private/tmp/nix-build-python3.13-llama-index-llms-openai-0.5.6.drv-0/llama_index_llms_openai-0.5.6
Unpacking to: unpacked/llama_index_llms_openai-0.5.6...OK
Repacking wheel as ./llama_index_llms_openai-0.5.6-py3-none-any.whl...OK
/private/tmp/nix-build-python3.13-llama-index-llms-openai-0.5.6.drv-0/llama_index_llms_openai-0.5.6
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_llms_openai-0.5.6-py3-none-any.whl
  - openai&lt;2,&gt;=1.81.0 not satisfied by version 2.2.0</pre>

python313Packages.vllm
<pre>  File &quot;/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1102, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 278, in run
  File &quot;/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 96, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 240, in build_extensions
  File &quot;&lt;string&gt;&quot;, line 218, in configure
  File &quot;/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;/private/tmp/nix-build-python3.13-vllm-0.11.0.drv-0/source&#x27;, &#x27;-G&#x27;, &#x27;Ninja&#x27;, &#x27;-DCMAKE_BUILD_TYPE=RelWithDebInfo&#x27;, &#x27;-DVLLM_TARGET_DEVICE=cpu&#x27;, &#x27;-DFETCHCONTENT_SOURCE_DIR_ONEDNN:STRING=/nix/store/vkm94q43aaaq98marcka4smwv03y6pqd-oneDNN-3.9.1-dev&#x27;, &#x27;-DVLLM_PYTHON_EXECUTABLE=/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/bin/python3.13&#x27;, &#x27;-DVLLM_PYTHON_PATH=/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/lib/python3.13/site-packages:/nix/store/d0a5jgdc485p6lfrzyqdyms1bszx6a93-python3.13-wheel-0.46.1/lib/python3.13/site-packages:/nix/store/a6lxpzhldm4kqz462a0m11v1jski44sy-python3.13-packaging-25.0/lib/python3.13/site-packages:/nix/store/2byfafyd3nmwmp72avbq55ffpg6sgjx6-python3.13-installer-0.7.0/lib/python3.13/site-packages:/nix/store/zx5wkfp1v5ywrmm135x5p32pf7anvm5v-python3.13-cmake-4.1.1/lib/python3.13/site-packages:/nix/store/xcq9l6fp930hp91hvfqd14haal91k1rj-python3.13-jinja2-3.1.6/lib/python3.13/site-packages:/nix/store/6ciy2rgb8hhv08ggh9i5i8nxvvhzz1i7-python3.13-markupsafe-3.0.2/lib/python3.13/site-packages:/nix/store/hrmqfcxv9i53k1w1q9q5n8b5jvq6c23x-python3.13-ninja-1.13.1/lib/python3.13/site-packages:/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages:/nix/store/bykgvlzagx30qkh26v2mcwv2y722mwvs-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages:/nix/store/xwpz63v22imv373v4kwhv3lrqijf3kbd-python3.13-typing-extensions-4.14.1/lib/python3.13/site-packages:/nix/store/75pjwgg4kj590kis87sk82bnr1fqprss-python3.13-astunparse-1.6.3/lib/python3.13/site-packages:/nix/store/1mk13273daidmz7xkp0hxqxvw16bk3ky-python3.13-six-1.17.0/lib/python3.13/site-packages:/nix/store/v3z339sq0lh9qbf07aqibw6j6f78zffv-python3.13-expecttest-0.2.1/lib/python3.13/site-packages:/nix/store/1k7fdvzvc6mjp7b1hpis36x2vbnfvicx-python3.13-filelock-3.18.0/lib/python3.13/site-packages:/nix/store/hgvpp8k47bldnh6z30l9w4gc87gkaagh-python3.13-fsspec-2025.3.2/lib/python3.13/site-packages:/nix/store/5zg9njzbj1rc4zcbn6hzfs60qizxrbfd-python3.13-hypothesis-6.136.9/lib/python3.13/site-packages:/nix/store/lhh5y1nyxmlq9fmhqiv0swq7khmky4pi-python3.13-attrs-25.3.0/lib/python3.13/site-packages:/nix/store/8zcsj6vy0hvxsh9fd70a8bmxw7dclq8d-python3.13-sortedcontainers-2.4.0/lib/python3.13/site-packages:/nix/store/w4ll5jwsq82nnmsf6xq4y0shxw43l14j-python3.13-networkx-3.5/lib/python3.13/site-packages:/nix/store/69y2sn9p69gqza0bc9dqh47ndzpmnxck-python3.13-psutil-7.0.0/lib/python3.13/site-packages:/nix/store/4bvibhyzl55gky7cxdla9q50l3isi7w6-python3.13-pyyaml-6.0.2/lib/python3.13/site-packages:/nix/store/16gj0mph2pvzgf0c4ysficrlrs4y3slj-python3.13-requests-2.32.5/lib/python3.13/site-packages:/nix/store/99mc2a73xywp44p6h932rqh4k72pm24h-python3.13-certifi-2025.07.14/lib/python3.13/site-packages:/nix/store/l57zf7yx3aksr3mdfj0h7361ar2jl1vb-python3.13-charset-normalizer-3.4.3/lib/python3.13/site-packages:/nix/store/mss34gdg621b4xiszmbicw47m6fh4hfm-python3.13-idna-3.10/lib/python3.13/site-packages:/nix/store/yn3qv1icsynvdwswb08l3a0b2ii9qqh7-python3.13-urllib3-2.5.0/lib/python3.13/site-packages:/nix/store/hkj0c5vh0vy3lmxhbpmrcm1vzc88ac8w-python3.13-sympy-1.14.0/lib/python3.13/site-packages:/nix/store/6gcr84lirwy9scy518ykpgx0zm97y73d-python3.13-mpmath-1.3.0/lib/python3.13/site-packages:/nix/store/67r0vfll54ygl7b3vy0lw4qnfgjbd4jc-python3.13-types-dataclasses-0.6.6/lib/python3.13/site-packages:/nix/store/pxjzz8ymnr0z84jsh2b18s67ypd5rn5m-python3.13-pillow-11.3.0/lib/python3.13/site-packages:/nix/store/f2p1njy7hdm83asy4032b9bj5sjjxkwy-python3.13-tensorboard-2.20.0/lib/python3.13/site-packages:/nix/store/lx9pmwmfbmr6h77wg9bsx5v4r33n4dwi-python3.13-absl-py-2.3.1/lib/python3.13/site-packages:/nix/store/hazjivwghylv6bcldvysa8zwdnd7ffza-python3.13-protobuf-6.32.1/lib/python3.13/site-packages:/nix/store/rb2715arwf03kiwnjxb4m6bgz87p2vq9-python3.13-grpcio-1.75.0/lib/python3.13/site-packages:/nix/store/lpydpifwmnjm74pgmrdyc81jpflkcn1q-python3.13-markdown-3.9.0/lib/python3.13/site-packages:/nix/store/kzryglcip13m6a32jk9ls07ifpshnfyj-python3.13-numpy-2.3.2/lib/python3.13/site-packages:/nix/store/dl9y01lb1pbvgjv0ihkckb5fr975sdxl-python3.13-tensorboard-data-server-0.7.2/lib/python3.13/site-packages:/nix/store/v9bh92yfjwji77i0qkzymigfghgiah53-python3.13-werkzeug-3.1.3/lib/python3.13/site-packages:/nix/store/bnasbmdfgm7ynry14b52nbaifdrqdkva-python3.13-standard-imghdr-3.13.0/lib/python3.13/site-packages:/nix/store/yz8gjwh7n8hapmb4fiqjj408v4wxzrda-python3.13-pybind11-3.0.1/lib/python3.13/site-packages:/nix/store/hsp1k7ldgp0g4gxn0kkgwgy0i8sz9cb9-python3.13-torch-2.8.0/lib/python3.13/site-packages:/nix/store/wbjb85jlglfj9z2ffz72i19irzwrw351-python3.13-cffi-1.17.1/lib/python3.13/site-packages:/nix/store/yz16w6m0lfzci3q1axx386z4ydyn7k9a-python3.13-pycparser-2.22/lib/python3.13/site-packages:/nix/store/hya80a52s22sq6qqv18iivd6z72v6ayv-python3.13-aioprometheus-unstable-2023-03-14/lib/python3.13/site-packages:/nix/store/0n4irv4d800nrd5h71r3b6w29sxdphdh-python3.13-orjson-3.11.3/lib/python3.13/site-packages:/nix/store/amv5rpspwa7hvf3mlnyliqbwbx32wz5c-python3.13-quantile-python-1.1/lib/python3.13/site-packages:/nix/store/a06w5wrb7rchsm91g8qcsrqv979whnzy-python3.13-blake3-1.0.7/lib/python3.13/site-packages:/nix/store/lhqx615kiqvxiv0h1ci7z5b4rhba3fg8-python3.13-cachetools-6.1.0/lib/python3.13/site-packages:/nix/store/jl9ccxdh9nxdx22fywkxh1a1v0gpyp6n-python3.13-cbor2-5.6.5/lib/python3.13/site-packages:/nix/store/5b26n542hg2iaj51lx88dc5av3r0nxfj-python3.13-depyf-0.19.0/lib/python3.13/site-packages:/nix/store/x1bq486sq2z4cg7va9m7xwzsbpsjmgvi-python3.13-astor-0.8.1/lib/python3.13/site-packages:/nix/store/q2dc9hx7y5xfsl0l91ny396w1qn2hqfr-python3.13-dill-0.4.0/lib/python3.13/site-packages:/nix/store/zg70a54v3fxqj9w45qsyv9imgbi8ram4-python3.13-fastapi-0.116.1/lib/python3.13/site-packages:/nix/store/f1vwx0n5vprhf6xafmsbn9334ygskrxg-python3.13-starlette-0.47.2/lib/python3.13/site-packages:/nix/store/jbz7qz1m871i78q2hmifd85zjf1b013x-python3.13-anyio-4.10.0/lib/python3.13/site-packages:/nix/store/58qcg0l3qhlbkf5zjsihdcj3rzlxj5n3-python3.13-sniffio-1.3.1/lib/python3.13/site-packages:/nix/store/svzga5j0xyybx8c57inlbspdld7f8did-python3.13-pydantic-2.11.7/lib/python3.13/site-packages:/nix/store/r4bby4mlr5g04sy0f31adc228a39pmba-python3.13-annotated-types-0.7.0/lib/python3.13/site-packages:/nix/store/2jkpfq7sgmys3yn6nd4i7c8sm4rcymc0-python3.13-pydantic-core-2.33.2/lib/python3.13/site-packages:/nix/store/smy05ars473r0s5zvq44cmswdmcdbhk4-python3.13-typing-inspection-0.4.1/lib/python3.13/site-packages:/nix/store/b1b4ffadjfz9f5hnjg3qdjkg2lf0nlym-python3.13-llguidance-1.2.0/lib/python3.13/site-packages:/nix/store/y5ykmisjq300s4a9yzhk0l0lcipv02i9-python3.13-lm-format-enforcer-0.11.3/lib/python3.13/site-packages:/nix/store/1pxv41cd4ywjq6i7fjdgxbnqyq0ilx10-python3.13-interegular-0.3.3/lib/python3.13/site-packages:/nix/store/dig6gb45j0hjjy32lxfxfj4ysf0s966n-python3.13-openai-2.2.0/lib/python3.13/site-packages:/nix/store/a2kw10hkh14d1bhv1m282z96ckrv02cr-python3.13-distro-1.9.0/lib/python3.13/site-packages:/nix/store/ymaydzm0nzdx8dflisai1ni1yl14py2s-python3.13-httpx-0.28.1/lib/python3.13/site-packages:/nix/store/clcj4ra6p8a2mxgfrqh696xm6lhd45hs-python3.13-httpcore-1.0.9/lib/python3.13/site-packages:/nix/store/h5hh1jhky1373wipwgsjla7m1caik5yn-python3.13-h11-0.16.0/lib/python3.13/site-packages:/nix/store/ljj22f5r62vkb2grhlskrr1kh9r30352-python3.13-jiter-0.8.2/lib/python3.13/site-packages:/nix/store/0q4z9dph7p73m6rda0kw1v5ksapmy2mp-python3.13-tqdm-4.67.1/lib/python3.13/site-packages:/nix/store/h09cb0mcawwpxsja1r2z5h1bkf6g66b0-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages:/nix/store/2cwvkvzrlxdgi9i0j81aki3aslia6gf7-python3.13-aiohappyeyeballs-2.6.1/lib/python3.13/site-packages:/nix/store/0348kg78d5bysmfdi4l85sgblwqs7h9l-python3.13-aiosignal-1.4.0/lib/python3.13/site-packages:/nix/store/50x6f31q8gahslfd7qgxv7zhq5rvw7cm-python3.13-frozenlist-1.7.0/lib/python3.13/site-packages:/nix/store/ibvz6wq21ng3df8hd8xzpizzdajqxg4b-python3.13-async-timeout-5.0.1/lib/python3.13/site-packages:/nix/store/h8gy9bv3z31k4pd4krxbvlfbcznp47z4-python3.13-multidict-6.6.4/lib/python3.13/site-packages:/nix/store/j70ys9wp57jssgyw73ww64j9fdipw4vv-python3.13-propcache-0.3.2/lib/python3.13/site-packages:/nix/store/vf36cp3pri8pj2iqiaf18nhyhz1sy8p4-python3.13-yarl-1.21.1/lib/python3.13/site-packages:/nix/store/dmssadbllbcl8hc2vwx1q1507f8njxb8-python3.13-aiodns-3.5.0/lib/python3.13/site-packages:/nix/store/d71bbfl141ywy9vwrp1whzq43nmn38j4-python3.13-pycares-4.9.0/lib/python3.13/site-packages:/nix/store/m5x0nyz4h89pcrkl7zkg369nc1p764wh-python3.13-brotli-1.1.0/lib/python3.13/site-packages:/nix/store/63bjx2rmi8lg90qbrni80q3j3llg1n2a-python3.13-httpx-aiohttp-0.1.8/lib/python3.13/site-packages:/nix/store/aya2vcl4yq1wx1gdw261qbyfip9lq2bd-python3.13-websockets-15.0.1/lib/python3.13/site-packages:/nix/store/62gv35b86szhd52w2077sq5lq9z6x5c7-python3.13-sounddevice-0.5.2/lib/python3.13/site-packages:/nix/store/pr9744sh7ffaf0wxp6dhbwq6brd8favc-python3.13-opencv-python-headless-4.12.0/lib/python3.13/site-packages:/nix/store/dmy1lfxf7spx0ykj9x0959pzn8llvhbz-opencv-4.12.0/lib/python3.13/site-packages:/nix/store/35lmlcshiqgch6ixyma4rpwlrq0sz8j8-python3.13-outlines-1.2.3/lib/python3.13/site-packages:/nix/store/y9yhcx8zjhyi1ql1wzk5i095zfnnfz08-python3.13-airportsdata-20250909.5/lib/python3.13/site-packages:/nix/store/7hzs23czqqwhk663xbvgjqxzryfb1rp7-python3.13-cloudpickle-3.1.1/lib/python3.13/site-packages:/nix/store/s1xd56kzikj7wxdg5fycg4yjvwwrdr96-python3.13-datasets-4.0.0/lib/python3.13/site-packages:/nix/store/y5s783ianbrcsqvxsm3vr9msjx9p2i1s-python3.13-huggingface-hub-0.35.0/lib/python3.13/site-packages:/nix/store/5lxg5pgyn2gbbhwzigx73bj6mxaj832y-python3.13-hf-xet-1.1.10/lib/python3.13/site-packages:/nix/store/380gl5bpzwwgkx429q6j4biqbv1jl8im-python3.13-multiprocess-0.70.18/lib/python3.13/site-packages:/nix/store/g925bishgb3rrihbfgnim2mwp3qxn0m9-python3.13-pandas-2.3.1/lib/python3.13/site-packages:/nix/store/lca8y5wizq9sgxjvwdhpqys2s82pj9m5-python3.13-python-dateutil-2.9.0.post0/lib/python3.13/site-packages:/nix/store/yqixw8ph1bb0w2iy7l55czr37sl8m3ln-python3.13-pytz-2025.2/lib/python3.13/site-packages:/nix/store/zynbz1dfxqn8wims2chs42jszjm3k7di-python3.13-tzdata-2025.2/lib/python3.13/site-packages:/nix/store/87zka94z21kvkvf9hh84wxrmynkh7p0g-python3.13-pyarrow-20.0.0/lib/python3.13/site-packages:/nix/store/g83fzn48j7zvwp00m50ldwcnrin3kgpm-python3.13-responses-0.25.7/lib/python3.13/site-packages:/nix/store/xa5z86yvf84swx997k0pj8n38llm6f94-python3.13-types-pyyaml-6.0.12.20250516/lib/python3.13/site-packages:/nix/store/wyqradzcfwahsn024mj7dnq7kk91nq8x-python3.13-types-toml-0.10.8.20240310/lib/python3.13/site-packages:/nix/store/zw4c2jl5f1py8dj542l1nd7pd0vafkm3-python3.13-xxhash-3.5.0/lib/python3.13/site-packages:/nix/store/9906kkkfsr3alq18bi0vg5fyvfp30mmj-python3.13-diskcache-5.6.3/lib/python3.13/site-packages:/nix/store/fca1zmkw2zd0arwwbn6vj2q3b2hq2grb-python3.13-genson-1.3.0/lib/python3.13/site-packages:/nix/store/0dxb45zmr1jsf0dxd9jj6ykjng2ya3zx-python3.13-iso3166-2.1.1/lib/python3.13/site-packages:/nix/store/g847zz8carylwl70fqyn6b2j2wmhy3pf-python3.13-jsonschema-4.25.0/lib/python3.13/site-packages:/nix/store/nw067zmw43qycgk1par6f8j96fcshyyj-python3.13-jsonpath-ng-1.7.0/lib/python3.13/site-packages:/nix/store/n4rll99gc14sngv43vqw028bjf9pll4b-python3.13-ply-3.11/lib/python3.13/site-packages:/nix/store/y8qqf308rd2p0jdrz69mdhq4rl95a85f-python3.13-jsonschema-specifications-2025.4.1/lib/python3.13/site-packages:/nix/store/cggvynw7ss3h8kv00444ai64hyykpq98-python3.13-referencing-0.36.2/lib/python3.13/site-packages:/nix/store/3c2rbr9kw7f8y7apjxlhik0j5c6k2ggc-python3.13-rpds-py-0.25.0/lib/python3.13/site-packages:/nix/store/fivlk62hj2pphs9mil76l5faf2p8iwrs-python3.13-lark-1.2.2/lib/python3.13/site-packages:/nix/store/9blwf6p6lp7lpqqz6xhw5cf620xcnnla-python3.13-regex-2025.7.34/lib/python3.13/site-packages:/nix/store/dg9y4rbkcx5bclagbfq6sj4yklivb005-python3.13-nest-asyncio-1.6.0/lib/python3.13/site-packages:/nix/store/anx8il3sml1a6n8pbm5wdk9bqf0h01kw-python3.13-outlines-core-0.2.11/lib/python3.13/site-packages:/nix/store/46f0171cqvghqlhs7a053ymlpjfz78zr-python3.13-pycountry-24.6.1/lib/python3.13/site-packages:/nix/store/03aipc98knw4b2h9az4g5qaqwsgjwz5h-python3.13-transformers-4.57.0/lib/python3.13/site-packages:/nix/store/4643bpfb3zw5spgl6502ligb6nw97ac4-python3.13-tokenizers-0.22.1/lib/python3.13/site-packages:/nix/store/q9qllr3ygpvn3370ab1lrhyw43s78dfj-python3.13-safetensors-0.6.2/lib/python3.13/site-packages:/nix/store/lawrqa11z3z49a9wi5gn2q9wxhmxxh03-python3.13-prometheus-fastapi-instrumentator-7.1.0/lib/python3.13/site-packages:/nix/store/i0lwbc66cvizb3mdkiy9x0v1f911l9d6-python3.13-prometheus-client-0.22.1/lib/python3.13/site-packages:/nix/store/rd9vyacli0g0hrg96w0793wjz2gvqx7l-python3.13-py-cpuinfo-9.0.0/lib/python3.13/site-packages:/nix/store/py4qh927wvzn75s71wkwdqajpalfr9r5-python3.13-pybase64-1.4.2/lib/python3.13/site-packages:/nix/store/zz02q9x1zk5krrmi75c4kmkfzl3a38ql-python3.13-python-json-logger-3.3.0/lib/python3.13/site-packages:/nix/store/864f277azyr6kkx1lv0k2s2a8kfbf2n7-python3.13-python-multipart-0.0.20/lib/python3.13/site-packages:/nix/store/hlcmfjqvzx60yk2npr5yvnjzffbqq2s7-python3.13-pyzmq-27.0.1/lib/python3.13/site-packages:/nix/store/nkfyiwflqbif8h0r27g79pxv2dmb0ixg-python3.13-ray-2.49.2/lib/python3.13/site-packages:/nix/store/if8jk62fq4jcarqxhwnxf5759axi2mck-python3.13-click-8.1.8/lib/python3.13/site-packages:/nix/store/qmwji92xrfzg5z3kfqwbffvln3ljfniv-python3.13-msgpack-1.1.1/lib/python3.13/site-packages:/nix/store/iwhdlkg5l86fp7zlnywj4ffp5322gz6b-python3.13-watchfiles-1.0.5/lib/python3.13/site-packages:/nix/store/2a4yvcnlr053s4dl78z2spbazxgffrj9-python3.13-sentencepiece-0.2.1/lib/python3.13/site-packages:/nix/store/gkv0qyvda9cy42jg3afdv1pp3d54w54d-python3.13-tiktoken-0.9.0/lib/python3.13/site-packages:/nix/store/b20m04jc0am4yy59gcahcrvwkxf6l0fs-python3.13-blobfile-3.0.0/lib/python3.13/site-packages:/nix/store/68dvv9rxi7g8a01r5gxvjrb2dgc5ggfm-python3.13-pycryptodomex-3.23.0/lib/python3.13/site-packages:/nix/store/6gsslm5696b3px39c02afqwpm9kax32a-python3.13-lxml-6.0.1/lib/python3.13/site-packages:/nix/store/s0b7mcda8y27p30ymqyhh2mrnjgycgl4-python3.13-msgspec-0.19.0/lib/python3.13/site-packages:/nix/store/rs6p845kx488fga5pikfgdi4scdnk9ww-python3.13-gguf-0.17.1/lib/python3.13/site-packages:/nix/store/z7xki6xj7xz7mpc62irz0fg0125mc7b7-python3.13-poetry-core-2.2.0/lib/python3.13/site-packages:/nix/store/rwmrvbmzrm8im9haxv7gqqwrsd9f814k-python3.13-einops-0.8.1/lib/python3.13/site-packages:/nix/store/jlk1rdncgacc9knp3pgl3zy1x5c55x98-python3.13-importlib-metadata-8.7.0/lib/python3.13/site-packages:/nix/store/1z59k0bfi3iracn8w1khnc6krm2a6gmb-python3.13-toml-0.10.2/lib/python3.13/site-packages:/nix/store/gi4k21k7856ap5pbhd2q9yk8sj397y64-python3.13-zipp-3.23.0/lib/python3.13/site-packages:/nix/store/6wrp51y5si1ql4nr22pjlzlzc6m57ig4-python3.13-partial-json-parser-0.2.1.1.post6/lib/python3.13/site-packages:/nix/store/i4cpjqmma2dm4jy7vf1s4mvws3wdlmjx-python3.13-compressed-tensors-0.11.0/lib/python3.13/site-packages:/nix/store/ravbjw5nkcapqj04m7bzgpplijinrfv6-python3.13-frozendict-2.4.6/lib/python3.13/site-packages:/nix/store/jnlcdpw8v9icim4n6i5i8hllqb8hbjdk-python3.13-mistral-common-1.8.4/lib/python3.13/site-packages:/nix/store/g224h34dnygkskp8wdaciv3fbfs8n24y-python3.13-pydantic-extra-types-2.10.5/lib/python3.13/site-packages:/nix/store/h3za7fjzq4nynrvlvfrppjmkahbwlrdl-python3.13-torchaudio-2.8.0/lib/python3.13/site-packages:/nix/store/s63z4nx1r0jq7fvrg576lg8ww0jjykhw-python3.13-torchvision-0.23.0/lib/python3.13/site-packages:/nix/store/58l6m09pqbbb483iyzifdqkvpqr54prp-python3.13-scipy-1.16.1/lib/python3.13/site-packages:/nix/store/x0bxmyvch6hqw5l6linivphpnp9swah8-python3.13-uvicorn-0.35.0/lib/python3.13/site-packages:/nix/store/fklfdfwvx7bfvkp8zvnbjc506pqs2a41-python3.13-xformers-0.0.30/lib/python3.13/site-packages:/nix/store/ssd9qkk7s80f02p69hm90i04ldvydhlh-python3.13-xgrammar-0.1.24/lib/python3.13/site-packages:/nix/store/v8hm484hcrhz036v8r70vivdqym64fq8-python3.13-mlx-lm-0.26.3/lib/python3.13/site-packages:/nix/store/jj07y1zj4b21p2cc50c6f9yf5drscrgi-python3.13-mlx-0.28.0/lib/python3.13/site-packages:/nix/store/2093p5486hl37m9qq9w2c3y326hdinsd-python3.13-numba-0.62.0/lib/python3.13/site-packages:/nix/store/gabbz90cgxshi1ixawbp6c64b4ykqa6l-python3.13-llvmlite-0.45.0/lib/python3.13/site-packages:/nix/store/8r3n0ylcrvira5a1gxh6kbpxqnhbd7zy-python3.13-opentelemetry-sdk-1.34.0/lib/python3.13/site-packages:/nix/store/4af0mlc67pdfdz1cn7rinxvwwapdgnr4-python3.13-opentelemetry-api-1.34.0/lib/python3.13/site-packages:/nix/store/1asddpqhfnx844315dns775w18qiph3c-python3.13-deprecated-1.2.18/lib/python3.13/site-packages:/nix/store/vc4dlybhhvl38bsyysxpmxspcyb6l0vv-python3.13-wrapt-1.17.2/lib/python3.13/site-packages:/nix/store/96pkkfkv7j1q8llmyji76ixizc33w2fd-python3.13-opentelemetry-semantic-conventions-0.55b0/lib/python3.13/site-packages:/nix/store/kg71a7wr61159cs5qvklnxlvrmq5fkpk-python3.13-opentelemetry-exporter-otlp-1.34.0/lib/python3.13/site-packages:/nix/store/8l2vl4hsbsc2ynp3g346svqf60vkmpwa-python3.13-opentelemetry-exporter-otlp-proto-grpc-1.34.0/lib/python3.13/site-packages:/nix/store/937wra582wvkln6bygh1kvq0grvqkjv0-python3.13-googleapis-common-protos-3.31.3/lib/python3.13/site-packages:/nix/store/n5sql21qwlvqmpsb4qa31hyddkfy72ih-python3.13-opentelemetry-exporter-otlp-proto-common-1.34.0/lib/python3.13/site-packages:/nix/store/j2hbiqqa3988q41zfxlc86ya14nljlq6-python3.13-opentelemetry-proto-1.34.0/lib/python3.13/site-packages:/nix/store/11080jh7qa97km4afkngbxxkrq5h5r4y-python3.13-opentelemetry-exporter-otlp-proto-http-1.34.0/lib/python3.13/site-packages:/nix/store/jvcky7vg8v4nd3sbczgknf1vp405cqsh-python3.13-bitsandbytes-0.47.0/lib/python3.13/site-packages:/nix/store/wdyhipn0fldqnyy48fm6904c2p4mzj2x-python3.13-setproctitle-1.3.6/lib/python3.13/site-packages:/nix/store/afd3wasmwn5qvkj07qw1p63gw13arq7z-python3.13-openai-harmony-0.0.4/lib/python3.13/site-packages:/nix/store/i3q237b3v4inxcr404r5m9x387qrxsm0-python3.13-httptools-0.6.4/lib/python3.13/site-packages:/nix/store/84ijsq8vqcaganaw8kylvys31c6wxi23-python3.13-python-dotenv-1.1.1/lib/python3.13/site-packages:/nix/store/xmacq92mxqx87fddg6xrjljzx5xrm8is-python3.13-uvloop-0.21.0/lib/python3.13/site-packages:/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/lib/python313.zip:/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/lib/python3.13:/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/lib/python3.13/lib-dynload:/nix/store/0y0rnnnpzgpmlggylzrr78k13rk2yxbm-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_vendor&#x27;, &#x27;-DFETCHCONTENT_BASE_DIR=/private/tmp/nix-build-python3.13-vllm-0.11.0.drv-0/source/.deps&#x27;, &#x27;-DCMAKE_JOB_POOL_COMPILE:STRING=compile&#x27;, &#x27;-DCMAKE_JOB_POOLS:STRING=compile=10&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
