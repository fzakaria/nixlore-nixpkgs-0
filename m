From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openai: 1.99.1 -> 1.99.9
Date: Mon, 11 Aug 2025 19:27:11 +0000
Message-ID: <432888.c3176566651@nixpkgs.nixlore.dev>
In-Reply-To: <432888@nixpkgs.nixlore.dev>
References: <432888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432888#issuecomment-3176566651
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 432888`
Commit: `72dd6efccaf0d2a37d9e63ce1123843d40b51eac`

---
### `aarch64-darwin`

  :x: 207 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.fnllm
- python312Packages.fnllm.dist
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
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-agent-openai.dist
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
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
- python312Packages.llama-index.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.fnllm
- python313Packages.fnllm.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.instructor
- python313Packages.instructor.dist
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
- python313Packages.llama-index-agent-openai
- python313Packages.llama-index-agent-openai.dist
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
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
- python313Packages.llama-index.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- shell-gpt
- shell-gpt.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 335 packages built:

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
- gpt-cli
- gpt-cli.dist
- imaginer
- lacus
- lacus.dist
- litellm
- litellm.dist
- llm
- mealie
- mealie.dist
- openai (python313Packages.openai)
- openai.dist (python313Packages.openai.dist)
- python312Packages.banks
- python312Packages.banks.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.fireworks-ai
- python312Packages.fireworks-ai.dist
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
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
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
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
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
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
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
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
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
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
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
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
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
- textlsp
- textlsp.dist
- tftui
- tftui.dist

---

Error logs: `aarch64-darwin`

python312Packages.fnllm
<pre>
fnllm_tests/unit/llm/services/test_json.py:27
  /private/tmp/nix-build-python3.12-fnllm-0.2.8.drv-0/fnllm-0.2.8/fnllm_tests/unit/llm/services/test_json.py:27: PytestCollectionWarning: cannot collect test class 'TestLLM' because it has a __init__ constructor (from: fnllm_tests/unit/llm/services/test_json.py)
    class TestLLM(BaseLLM):

fnllm_tests/unit/llm/services/test_retryer.py:15
  /private/tmp/nix-build-python3.12-fnllm-0.2.8.drv-0/fnllm-0.2.8/fnllm_tests/unit/llm/services/test_retryer.py:15: PytestCollectionWarning: cannot collect test class 'TestError' because it has a __init__ constructor (from: fnllm_tests/unit/llm/services/test_retryer.py)
    class TestError(BaseException): ...

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR fnllm_tests/unit/openai/factories/test_chat.py
ERROR fnllm_tests/unit/openai/factories/test_client.py
ERROR fnllm_tests/unit/openai/factories/test_embeddings.py
ERROR fnllm_tests/unit/openai/factories/test_utils.py
ERROR fnllm_tests/unit/openai/llm - ImportError: cannot import name 'ChatCompletionMessageToolCall' from 'openai.types.chat.chat_completion_message_tool_call' (/nix/store/djc8mp8hwwfm08bgjcw9xmyjgf9ikria-python3.12-openai-1.99.7/lib/python3.12/site-packages/openai/types/chat/chat_completion_message_tool_call.py)
ERROR fnllm_tests/unit/openai/services/test_text_service.py
ERROR fnllm_tests/unit/openai/test_roles.py
!!!!!!!!!!!!!!!!!!! Interrupted: 7 errors during collection !!!!!!!!!!!!!!!!!!!!
================= 15 deselected, 3 warnings, 7 errors in 4.74s =================</pre>

python312Packages.instructor
<pre>asyncio: mode=Mode.STRICT, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ...
collecting 6 items
collecting 142 items / 1 error
collected 195 items / 1 error / 18 deselected / 177 selected

==================================== ERRORS ====================================
________________ ERROR collecting tests/test_function_calls.py _________________
ImportError while importing test module '/private/tmp/nix-build-python3.12-instructor-1.7.9.drv-0/source/tests/test_function_calls.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/dm4fl983hky9lxj9bw3l7i0jnb4j408m-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_function_calls.py:6: in <module>
    from openai.types.chat.chat_completion_message_tool_call import (
E   ImportError: cannot import name 'ChatCompletionMessageToolCall' from 'openai.types.chat.chat_completion_message_tool_call' (/nix/store/djc8mp8hwwfm08bgjcw9xmyjgf9ikria-python3.12-openai-1.99.7/lib/python3.12/site-packages/openai/types/chat/chat_completion_message_tool_call.py)
=========================== short test summary info ============================
ERROR tests/test_function_calls.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 18 deselected, 1 error in 2.18s ========================</pre>

python312Packages.llama-index-embeddings-openai
<pre>Check whether the following modules can be imported: llama_index.embeddings.openai
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/dm4fl983hky9lxj9bw3l7i0jnb4j408m-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/ac9hp61nyrvmjdz9rcqzrb22fj65bazn-python3.12-llama-index-embeddings-openai-0.3.1/lib/python3.12/site-packages/llama_index/embeddings/openai/__init__.py", line 1, in <module>
    from llama_index.embeddings.openai.base import (
  File "/nix/store/ac9hp61nyrvmjdz9rcqzrb22fj65bazn-python3.12-llama-index-embeddings-openai-0.3.1/lib/python3.12/site-packages/llama_index/embeddings/openai/base.py", line 10, in <module>
    from llama_index.embeddings.openai.utils import (
  File "/nix/store/ac9hp61nyrvmjdz9rcqzrb22fj65bazn-python3.12-llama-index-embeddings-openai-0.3.1/lib/python3.12/site-packages/llama_index/embeddings/openai/utils.py", line 18, in <module>
    from openai.types.chat import ChatCompletionMessageToolCall
ImportError: cannot import name 'ChatCompletionMessageToolCall' from 'openai.types.chat' (/nix/store/djc8mp8hwwfm08bgjcw9xmyjgf9ikria-python3.12-openai-1.99.7/lib/python3.12/site-packages/openai/types/chat/__init__.py). Did you mean: 'ChatCompletionMessageToolCallParam'?</pre>

python312Packages.llama-index-llms-openai
<pre>Check whether the following modules can be imported: llama_index.llms.openai
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/dm4fl983hky9lxj9bw3l7i0jnb4j408m-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/79xc9pa17ylvzxvyl41rrzkn5hacisl0-python3.12-llama-index-llms-openai-0.4.7/lib/python3.12/site-packages/llama_index/llms/openai/__init__.py", line 1, in <module>
    from llama_index.llms.openai.base import AsyncOpenAI, OpenAI, SyncOpenAI, Tokenizer
  File "/nix/store/79xc9pa17ylvzxvyl41rrzkn5hacisl0-python3.12-llama-index-llms-openai-0.4.7/lib/python3.12/site-packages/llama_index/llms/openai/base.py", line 66, in <module>
    from llama_index.llms.openai.utils import (
  File "/nix/store/79xc9pa17ylvzxvyl41rrzkn5hacisl0-python3.12-llama-index-llms-openai-0.4.7/lib/python3.12/site-packages/llama_index/llms/openai/utils.py", line 7, in <module>
    from openai.types.chat import ChatCompletionMessageParam, ChatCompletionMessageToolCall
ImportError: cannot import name 'ChatCompletionMessageToolCall' from 'openai.types.chat' (/nix/store/djc8mp8hwwfm08bgjcw9xmyjgf9ikria-python3.12-openai-1.99.7/lib/python3.12/site-packages/openai/types/chat/__init__.py). Did you mean: 'ChatCompletionMessageToolCallParam'?</pre>

python313Packages.fnllm
<pre>
fnllm_tests/unit/llm/services/test_json.py:27
  /private/tmp/nix-build-python3.13-fnllm-0.2.8.drv-0/fnllm-0.2.8/fnllm_tests/unit/llm/services/test_json.py:27: PytestCollectionWarning: cannot collect test class 'TestLLM' because it has a __init__ constructor (from: fnllm_tests/unit/llm/services/test_json.py)
    class TestLLM(BaseLLM):

fnllm_tests/unit/llm/services/test_retryer.py:15
  /private/tmp/nix-build-python3.13-fnllm-0.2.8.drv-0/fnllm-0.2.8/fnllm_tests/unit/llm/services/test_retryer.py:15: PytestCollectionWarning: cannot collect test class 'TestError' because it has a __init__ constructor (from: fnllm_tests/unit/llm/services/test_retryer.py)
    class TestError(BaseException): ...

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR fnllm_tests/unit/openai/factories/test_chat.py
ERROR fnllm_tests/unit/openai/factories/test_client.py
ERROR fnllm_tests/unit/openai/factories/test_embeddings.py
ERROR fnllm_tests/unit/openai/factories/test_utils.py
ERROR fnllm_tests/unit/openai/llm - ImportError: cannot import name 'ChatCompletionMessageToolCall' from 'openai.types.chat.chat_completion_message_tool_call' (/nix/store/zxcw554lrnsap7bz7ip4gkxx56m2mgpq-python3.13-openai-1.99.7/lib/python3.13/site-packages/openai/types/chat/chat_completion_message_tool_call.py)
ERROR fnllm_tests/unit/openai/services/test_text_service.py
ERROR fnllm_tests/unit/openai/test_roles.py
!!!!!!!!!!!!!!!!!!! Interrupted: 7 errors during collection !!!!!!!!!!!!!!!!!!!!
================= 15 deselected, 3 warnings, 7 errors in 4.51s =================</pre>

python313Packages.instructor
<pre>plugins: anyio-4.9.0, asyncio-0.26.0
asyncio: mode=Mode.STRICT, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ...
collecting 6 items
collected 195 items / 1 error / 18 deselected / 177 selected

==================================== ERRORS ====================================
________________ ERROR collecting tests/test_function_calls.py _________________
ImportError while importing test module '/private/tmp/nix-build-python3.13-instructor-1.7.9.drv-0/source/tests/test_function_calls.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_function_calls.py:6: in <module>
    from openai.types.chat.chat_completion_message_tool_call import (
E   ImportError: cannot import name 'ChatCompletionMessageToolCall' from 'openai.types.chat.chat_completion_message_tool_call' (/nix/store/zxcw554lrnsap7bz7ip4gkxx56m2mgpq-python3.13-openai-1.99.7/lib/python3.13/site-packages/openai/types/chat/chat_completion_message_tool_call.py)
=========================== short test summary info ============================
ERROR tests/test_function_calls.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 18 deselected, 1 error in 1.74s ========================</pre>

python313Packages.llama-index-embeddings-openai
<pre>  File "/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/jbbs40gsq5qgghwlr8xcps4kkwfyxs4z-python3.13-llama-index-embeddings-openai-0.3.1/lib/python3.13/site-packages/llama_index/embeddings/openai/__init__.py", line 1, in <module>
    from llama_index.embeddings.openai.base import (
    ...<4 lines>...
    )
  File "/nix/store/jbbs40gsq5qgghwlr8xcps4kkwfyxs4z-python3.13-llama-index-embeddings-openai-0.3.1/lib/python3.13/site-packages/llama_index/embeddings/openai/base.py", line 10, in <module>
    from llama_index.embeddings.openai.utils import (
    ...<4 lines>...
    )
  File "/nix/store/jbbs40gsq5qgghwlr8xcps4kkwfyxs4z-python3.13-llama-index-embeddings-openai-0.3.1/lib/python3.13/site-packages/llama_index/embeddings/openai/utils.py", line 18, in <module>
    from openai.types.chat import ChatCompletionMessageToolCall
ImportError: cannot import name 'ChatCompletionMessageToolCall' from 'openai.types.chat' (/nix/store/zxcw554lrnsap7bz7ip4gkxx56m2mgpq-python3.13-openai-1.99.7/lib/python3.13/site-packages/openai/types/chat/__init__.py)</pre>

python313Packages.llama-index-llms-openai
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/raqhqj2870h78g4jwdnhkryddzicrd39-python3.13-llama-index-llms-openai-0.4.7/lib/python3.13/site-packages/llama_index/llms/openai/__init__.py", line 1, in <module>
    from llama_index.llms.openai.base import AsyncOpenAI, OpenAI, SyncOpenAI, Tokenizer
  File "/nix/store/raqhqj2870h78g4jwdnhkryddzicrd39-python3.13-llama-index-llms-openai-0.4.7/lib/python3.13/site-packages/llama_index/llms/openai/base.py", line 66, in <module>
    from llama_index.llms.openai.utils import (
    ...<14 lines>...
    )
  File "/nix/store/raqhqj2870h78g4jwdnhkryddzicrd39-python3.13-llama-index-llms-openai-0.4.7/lib/python3.13/site-packages/llama_index/llms/openai/utils.py", line 7, in <module>
    from openai.types.chat import ChatCompletionMessageParam, ChatCompletionMessageToolCall
ImportError: cannot import name 'ChatCompletionMessageToolCall' from 'openai.types.chat' (/nix/store/zxcw554lrnsap7bz7ip4gkxx56m2mgpq-python3.13-openai-1.99.7/lib/python3.13/site-packages/openai/types/chat/__init__.py)</pre>
