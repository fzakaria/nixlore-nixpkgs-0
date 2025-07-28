From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.openai: 1.97.0 -> 1.97.1, python3Packages.mcp: 1.9.4 -> 1.12.2, python3Packages.openai-agents: 0.0.13 -> 0.2.3
Date: Mon, 28 Jul 2025 15:25:48 +0000
Message-ID: <429113.c3127752018@nixpkgs.nixlore.dev>
In-Reply-To: <429113@nixpkgs.nixlore.dev>
References: <429113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429113#issuecomment-3127752018
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429113`
Commit: `cb855f92a57b97fbd7a0f469a64e4e1415a6803a`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist
- python312Packages.great-expectations
- python312Packages.great-expectations.dist
- python312Packages.haystack-ai
- python312Packages.haystack-ai.dist
- python313Packages.great-expectations
- python313Packages.great-expectations.dist
- python313Packages.haystack-ai
- python313Packages.haystack-ai.dist

  :x: 206 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- home-assistant-component-tests.openai_conversation
- mcp-proxy
- mcp-proxy.dist
- mlflow-server
- mlflow-server.dist
- newelle
- oterm
- oterm.dist
- private-gpt
- private-gpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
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
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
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
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 391 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- alpaca
- chatblade
- chatblade.dist
- checkov
- checkov.dist
- frigate
- gnome-frog
- gpt-cli
- gpt-cli.dist
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- imaginer
- lacus
- lacus.dist
- lasuite-docs
- lasuite-docs.dist
- litellm
- litellm.dist
- llm
- mealie
- mealie.dist
- open-interpreter (python313Packages.open-interpreter)
- open-interpreter.dist (python313Packages.open-interpreter.dist)
- open-webui
- open-webui.dist
- openai (python313Packages.openai)
- openai.dist (python313Packages.openai.dist)
- pentestgpt
- pentestgpt.dist
- python312Packages.banks
- python312Packages.banks.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fireworks-ai
- python312Packages.fireworks-ai.dist
- python312Packages.fnllm
- python312Packages.fnllm.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.jupysql
- python312Packages.jupysql-plugin
- python312Packages.jupysql-plugin.dist
- python312Packages.jupysql.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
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
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.litellm
- python312Packages.litellm.dist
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
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.open-interpreter
- python312Packages.open-interpreter.dist
- python312Packages.openai
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python312Packages.openai.dist
- python312Packages.ploomber-core
- python312Packages.ploomber-core.dist
- python312Packages.ploomber-extension
- python312Packages.ploomber-extension.dist
- python312Packages.posthog
- python312Packages.posthog.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.sqlite-vec
- python312Packages.sqlite-vec.dist
- python313Packages.banks
- python313Packages.banks.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.fnllm
- python313Packages.fnllm.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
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
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python313Packages.ploomber-extension
- python313Packages.ploomber-extension.dist
- python313Packages.posthog
- python313Packages.posthog.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.sqlite-vec
- python313Packages.sqlite-vec.dist
- rembg
- rembg.dist
- seagoat
- seagoat.dist
- shell-genie
- shell-genie.dist
- shell-gpt
- shell-gpt.dist
- sploitscan
- sploitscan.dist
- textlsp
- textlsp.dist
- tftui
- tftui.dist
- vectorcode
- vectorcode.dist
- vimPlugins.aider-nvim
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

home-assistant-component-tests.openai_conversation
<pre>        __loader__ = <_pytest.assertion.rewrite.AssertionRewritingHook object at 0x7ffff696fa10>
        __name__   = 'tests.components.openai_conversation.test_conversation'
        __package__ = 'tests.components.openai_conversation'
        __spec__   = ModuleSpec(name='tests.components.openai_conversation.test_conversation', loader=<_pytest.assertion.rewrite.AssertionRewritingHook object at 0x7ffff696fa10>, origin='/build/source/tests/components/openai_conversation/test_conversation.py')
        async_expose_entity = <function async_expose_entity at 0x7fffefd365c0>
        async_setup_component = <function async_setup_component at 0x7ffff2cc4900>
        conversation = <module 'homeassistant.components.conversation' from '/build/source/homeassistant/components/conversation/__init__.py'>
        httpx      = <module 'httpx' from '/nix/store/sf83g9m0110k3h9kkhgx1afr97fwdrzh-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/__init__.py'>
        intent     = <module 'homeassistant.helpers.intent' from '/build/source/homeassistant/helpers/intent.py'>
        mock_chat_log = <function mock_chat_log at 0x7fffee263ec0>
        mock_create_stream = <function mock_create_stream at 0x7fffee263a60>
        patch      = <function patch at 0x7ffff5571f80>
        pytest     = <module 'pytest' from '/nix/store/irg9b8cr3rxqkmgvalddzh5ps6lxzva3-python3.13-pytest-8.3.5/lib/python3.13/site-packages/pytest/__init__.py'>
        test_entity = <function test_entity at 0x7fffee2705e0>
        test_error_handling = <function test_error_handling at 0x7fffee270680>
        test_incomplete_response = <function test_incomplete_response at 0x7fffee270720>
=========================== short test summary info ============================
ERROR tests/components/openai_conversation/test_conversation.py - pydantic_core._pydantic_core.ValidationError: 1 validation error for Respon...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.76s ===============================</pre>

mcp-proxy
<pre>          |     complete_callback.assert_called_with(
          |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
          |         types.PromptReference(type="ref/prompt", name="name"),
          |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
          |         types.CompletionArgument(name="name", value="value"),
          |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
          |     )
          |     ^
          |   File "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/unittest/mock.py", line 979, in assert_called_with
          |     raise AssertionError(_error_message()) from cause
          | AssertionError: expected call not found.
          | Expected: mock(PromptReference(type='ref/prompt', name='name'), CompletionArgument(name='name', value='value'))
          |   Actual: mock(PromptReference(type='ref/prompt', name='name'), CompletionArgument(name='name', value='value'), None)
          +------------------------------------
=========================== short test summary info ============================
FAILED tests/test_proxy_server.py::test_call_tool[server-AsyncMock] - ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
FAILED tests/test_proxy_server.py::test_call_tool[proxy-AsyncMock] - ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
FAILED tests/test_proxy_server.py::test_complete[server-AsyncMock] - ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
FAILED tests/test_proxy_server.py::test_complete[proxy-AsyncMock] - ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
=================== 4 failed, 61 passed, 1 skipped in 1.78s ====================</pre>

python312Packages.fastmcp
<pre>  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/tools/test_tool.py::TestConvertResultToContent::test_process_as_single_item_flag - assert '[\n  1,\n  {... null\n  }\n]' == '[\n  1,\n  {... null\n  }\n]'
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_unauthorized_access - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_authorized_access - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_invalid_token_raises_401 - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_expired_token - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_bad_signature - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_insufficient_scopes - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_sufficient_scopes - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_unauthorized - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_ping - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_list_tools - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_call_tool - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_list_resources - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_read_resource - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_oauth_server_metadata_discovery - RuntimeError: Server failed to start after 10 attempts
= 1 failed, 555 passed, 740 skipped, 1 deselected, 879 warnings, 14 errors in 18.20s =</pre>

python312Packages.langchain-openai
<pre>plugins: anyio-4.9.0, langsmith-0.3.45, asyncio-0.26.0, benchmark-5.1.0, codspeed-3.2.0, recording-0.13.4, socket-0.7.0, syrupy-4.9.1, cov-nixpkgs-stub-1.0.0, mock-3.14.1, requests-mock-1.12.1
asyncio: mode=Mode.AUTO, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ...
collecting 5 items
collecting 145 items
collecting 168 items / 1 error
collected 237 items / 1 error / 37 deselected / 200 selected

==================================== ERRORS ====================================
____ ERROR collecting tests/unit_tests/chat_models/test_responses_stream.py ____
tests/unit_tests/chat_models/test_responses_stream.py:234: in <module>
    ResponseTextDeltaEvent(
E   pydantic_core._pydantic_core.ValidationError: 1 validation error for ResponseTextDeltaEvent
E   logprobs
E     Field required [type=missing, input_value={'content_index': 0, 'del...onse.output_text.delta'}, input_type=dict]
E       For further information visit https://errors.pydantic.dev/2.11/v/missing
=========================== short test summary info ============================
ERROR tests/unit_tests/chat_models/test_responses_stream.py - pydantic_core._pydantic_core.ValidationError: 1 validation error for Respon...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 37 deselected, 1 error in 3.75s ========================</pre>

python312Packages.smolagents
<pre>==================================== ERRORS ====================================
_____________________ ERROR collecting tests/test_types.py _____________________
ImportError while importing test module '/build/source/tests/test_types.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_types.py:21: in <module>
    from transformers.testing_utils import (
E   ImportError: cannot import name 'require_soundfile' from 'transformers.testing_utils' (/nix/store/1qbmlivmw3zkgscmahsch9q6amnlvhz2-python3.12-transformers-4.54.0/lib/python3.12/site-packages/transformers/testing_utils.py)
=============================== warnings summary ===============================
tests/test_all_docs.py:107
  /build/source/tests/test_all_docs.py:107: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(100)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_types.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 40 deselected, 1 warning, 1 error in 5.75s ==================</pre>

vllm
<pre>  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/qxm0gs4kckhvgffa9lgv71njf8slmfk7-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/__init__.py", line 13, in <module>
    from vllm.engine.arg_utils import AsyncEngineArgs, EngineArgs
  File "/nix/store/qxm0gs4kckhvgffa9lgv71njf8slmfk7-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/engine/arg_utils.py", line 22, in <module>
    from vllm.config import (BlockSize, CacheConfig, CacheDType, CompilationConfig,
  File "/nix/store/qxm0gs4kckhvgffa9lgv71njf8slmfk7-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/config.py", line 43, in <module>
    from vllm.transformers_utils.config import (
  File "/nix/store/qxm0gs4kckhvgffa9lgv71njf8slmfk7-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/transformers_utils/config.py", line 33, in <module>
    from vllm.transformers_utils.configs import (ChatGLMConfig, Cohere2Config,
  File "/nix/store/qxm0gs4kckhvgffa9lgv71njf8slmfk7-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/transformers_utils/configs/__init__.py", line 28, in <module>
    from vllm.transformers_utils.configs.ovis import OvisConfig
  File "/nix/store/qxm0gs4kckhvgffa9lgv71njf8slmfk7-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/transformers_utils/configs/ovis.py", line 76, in <module>
    AutoConfig.register("aimv2", AIMv2Config)
  File "/nix/store/1qbmlivmw3zkgscmahsch9q6amnlvhz2-python3.12-transformers-4.54.0/lib/python3.12/site-packages/transformers/models/auto/configuration_auto.py", line 1306, in register
    CONFIG_MAPPING.register(model_type, config, exist_ok=exist_ok)
  File "/nix/store/1qbmlivmw3zkgscmahsch9q6amnlvhz2-python3.12-transformers-4.54.0/lib/python3.12/site-packages/transformers/models/auto/configuration_auto.py", line 993, in register
    raise ValueError(f"'{key}' is already used by a Transformers config, pick another name.")
ValueError: 'aimv2' is already used by a Transformers config, pick another name.</pre>

python313Packages.fastmcp
<pre>  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/tools/test_tool.py::TestConvertResultToContent::test_process_as_single_item_flag - assert '[\n  1,\n  {... null\n  }\n]' == '[\n  1,\n  {... null\n  }\n]'
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_unauthorized_access - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_authorized_access - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_invalid_token_raises_401 - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_expired_token - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_bad_signature - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_insufficient_scopes - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_sufficient_scopes - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_unauthorized - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_ping - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_list_tools - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_call_tool - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_list_resources - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_read_resource - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_oauth_server_metadata_discovery - RuntimeError: Server failed to start after 10 attempts
= 1 failed, 555 passed, 740 skipped, 1 deselected, 863 warnings, 14 errors in 17.48s =</pre>

python313Packages.langchain-openai
<pre>plugins: anyio-4.9.0, langsmith-0.3.45, asyncio-0.26.0, benchmark-5.1.0, codspeed-3.2.0, recording-0.13.4, socket-0.7.0, syrupy-4.9.1, cov-nixpkgs-stub-1.0.0, mock-3.14.1, requests-mock-1.12.1
asyncio: mode=Mode.AUTO, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ...
collecting 5 items
collecting 145 items
collecting 168 items / 1 error
collected 237 items / 1 error / 37 deselected / 200 selected

==================================== ERRORS ====================================
____ ERROR collecting tests/unit_tests/chat_models/test_responses_stream.py ____
tests/unit_tests/chat_models/test_responses_stream.py:234: in <module>
    ResponseTextDeltaEvent(
E   pydantic_core._pydantic_core.ValidationError: 1 validation error for ResponseTextDeltaEvent
E   logprobs
E     Field required [type=missing, input_value={'content_index': 0, 'del...onse.output_text.delta'}, input_type=dict]
E       For further information visit https://errors.pydantic.dev/2.11/v/missing
=========================== short test summary info ============================
ERROR tests/unit_tests/chat_models/test_responses_stream.py - pydantic_core._pydantic_core.ValidationError: 1 validation error for Respon...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 37 deselected, 1 error in 3.59s ========================</pre>

python313Packages.smolagents
<pre>==================================== ERRORS ====================================
_____________________ ERROR collecting tests/test_types.py _____________________
ImportError while importing test module '/build/source/tests/test_types.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_types.py:21: in <module>
    from transformers.testing_utils import (
E   ImportError: cannot import name 'require_soundfile' from 'transformers.testing_utils' (/nix/store/l98rbcwrd9yvpvhhpgjvr7796fvb3h4c-python3.13-transformers-4.54.0/lib/python3.13/site-packages/transformers/testing_utils.py)
=============================== warnings summary ===============================
tests/test_all_docs.py:107
  /build/source/tests/test_all_docs.py:107: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(100)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_types.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 40 deselected, 1 warning, 1 error in 5.45s ==================</pre>
