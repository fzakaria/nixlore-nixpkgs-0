From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-core: 1.5.1 -> 1.5.4
Date: Mon, 10 Aug 2026 20:55:46 +0000
Message-ID: <549339.c5245863444@nixpkgs.nixlore.dev>
In-Reply-To: <549339@nixpkgs.nixlore.dev>
References: <549339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549339#issuecomment-5245863444
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/fe59ce19dce823b608932cf3feb39e29fdaa0694) · 2e7242f9faf582393fe84f30949564c43d27135e → b707ab13d1c6b3b56b59122d5a5d16d494352715

Expand this for a reproducible command.
```sh
npb --base 2e7242f9faf582393fe84f30949564c43d27135e --head e087b1f0d93c39088c021cdec8b234e689fd8263 --patch e087b1f0d93c39088c021cdec8b234e689fd8263...b707ab13d1c6b3b56b59122d5a5d16d494352715 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 4 packages
- `python313Packages.great-tables`
- `python313Packages.langchain-core.tests.pytest`
- `python314Packages.great-tables`
- `python314Packages.langchain-core.tests.pytest`

🚫 → 🚫 · 2 packages
- `python313Packages.sphinx-llm`
- `python314Packages.sphinx-llm`

✅ → ✅ · 85 packages
- `langgraph-cli`
- `mlflow-server`
- `open-webui.tests.open-webui`
- `open-webui`
- `python313Packages.daft`
- `python313Packages.databricks-sdk`
- `python313Packages.langchain-anthropic`
- `python313Packages.langchain-aws`
- `python313Packages.langchain-azure-dynamic-sessions`
- `python313Packages.langchain-chroma`
- `python313Packages.langchain-classic`
- `python313Packages.langchain-community`
- `python313Packages.langchain-core`
- `python313Packages.langchain-deepseek`
- `python313Packages.langchain-fireworks`
- `python313Packages.langchain-google-genai`
- `python313Packages.langchain-groq`
- `python313Packages.langchain-huggingface`
- `python313Packages.langchain-mistralai`
- `python313Packages.langchain-mongodb`
- `python313Packages.langchain-ollama`
- `python313Packages.langchain-openai`
- `python313Packages.langchain-perplexity`
- `python313Packages.langchain-tests`
- `python313Packages.langchain-text-splitters`
- `python313Packages.langchain-xai`
- `python313Packages.langchain`
- `python313Packages.langgraph-checkpoint-mongodb`
- `python313Packages.langgraph-checkpoint-postgres`
- `python313Packages.langgraph-checkpoint-sqlite`
- `python313Packages.langgraph-checkpoint`
- `python313Packages.langgraph-cli`
- `python313Packages.langgraph-prebuilt`
- `python313Packages.langgraph-runtime-inmem`
- `python313Packages.langgraph-sdk`
- `python313Packages.langgraph-store-mongodb`
- `python313Packages.langgraph`
- `python313Packages.mlflow-skinny`
- `python313Packages.mlflow-tracing`
- `python313Packages.mlflow`
- `python313Packages.mmcv`
- `python313Packages.mmengine`
- `python313Packages.sagemaker-mlflow`
- `python313Packages.shiny`
- `python314Packages.daft`
- `python314Packages.databricks-sdk`
- `python314Packages.langchain-anthropic`
- `python314Packages.langchain-aws`
- `python314Packages.langchain-azure-dynamic-sessions`
- `python314Packages.langchain-chroma`
- `python314Packages.langchain-classic`
- `python314Packages.langchain-community`
- `python314Packages.langchain-core`
- `python314Packages.langchain-deepseek`
- `python314Packages.langchain-fireworks`
- `python314Packages.langchain-google-genai`
- `python314Packages.langchain-groq`
- `python314Packages.langchain-huggingface`
- `python314Packages.langchain-mistralai`
- `python314Packages.langchain-mongodb`
- `python314Packages.langchain-ollama`
- `python314Packages.langchain-openai`
- `python314Packages.langchain-perplexity`
- `python314Packages.langchain-tests`
- `python314Packages.langchain-text-splitters`
- `python314Packages.langchain-xai`
- `python314Packages.langchain`
- `python314Packages.langgraph-checkpoint-mongodb`
- `python314Packages.langgraph-checkpoint-postgres`
- `python314Packages.langgraph-checkpoint-sqlite`
- `python314Packages.langgraph-checkpoint`
- `python314Packages.langgraph-cli`
- `python314Packages.langgraph-prebuilt`
- `python314Packages.langgraph-runtime-inmem`
- `python314Packages.langgraph-sdk`
- `python314Packages.langgraph-store-mongodb`
- `python314Packages.langgraph`
- `python314Packages.mlflow-skinny`
- `python314Packages.mlflow-tracing`
- `python314Packages.mlflow`
- `python314Packages.mmcv`
- `python314Packages.mmengine`
- `python314Packages.sagemaker-mlflow`
- `python314Packages.shiny`
- `tests.config-nix-unit`

### `aarch64-linux`

❌ → ❌ · 4 packages
- `python313Packages.great-tables`
- `python313Packages.langchain-core.tests.pytest`
- `python314Packages.great-tables`
- `python314Packages.langchain-core.tests.pytest`

🚫 → 🚫 · 2 packages
- `python313Packages.sphinx-llm`
- `python314Packages.sphinx-llm`

✅ → ✅ · 85 packages
- `langgraph-cli`
- `mlflow-server`
- `open-webui.tests.open-webui`
- `open-webui`
- `python313Packages.daft`
- `python313Packages.databricks-sdk`
- `python313Packages.langchain-anthropic`
- `python313Packages.langchain-aws`
- `python313Packages.langchain-azure-dynamic-sessions`
- `python313Packages.langchain-chroma`
- `python313Packages.langchain-classic`
- `python313Packages.langchain-community`
- `python313Packages.langchain-core`
- `python313Packages.langchain-deepseek`
- `python313Packages.langchain-fireworks`
- `python313Packages.langchain-google-genai`
- `python313Packages.langchain-groq`
- `python313Packages.langchain-huggingface`
- `python313Packages.langchain-mistralai`
- `python313Packages.langchain-mongodb`
- `python313Packages.langchain-ollama`
- `python313Packages.langchain-openai`
- `python313Packages.langchain-perplexity`
- `python313Packages.langchain-tests`
- `python313Packages.langchain-text-splitters`
- `python313Packages.langchain-xai`
- `python313Packages.langchain`
- `python313Packages.langgraph-checkpoint-mongodb`
- `python313Packages.langgraph-checkpoint-postgres`
- `python313Packages.langgraph-checkpoint-sqlite`
- `python313Packages.langgraph-checkpoint`
- `python313Packages.langgraph-cli`
- `python313Packages.langgraph-prebuilt`
- `python313Packages.langgraph-runtime-inmem`
- `python313Packages.langgraph-sdk`
- `python313Packages.langgraph-store-mongodb`
- `python313Packages.langgraph`
- `python313Packages.mlflow-skinny`
- `python313Packages.mlflow-tracing`
- `python313Packages.mlflow`
- `python313Packages.mmcv`
- `python313Packages.mmengine`
- `python313Packages.sagemaker-mlflow`
- `python313Packages.shiny`
- `python314Packages.daft`
- `python314Packages.databricks-sdk`
- `python314Packages.langchain-anthropic`
- `python314Packages.langchain-aws`
- `python314Packages.langchain-azure-dynamic-sessions`
- `python314Packages.langchain-chroma`
- `python314Packages.langchain-classic`
- `python314Packages.langchain-community`
- `python314Packages.langchain-core`
- `python314Packages.langchain-deepseek`
- `python314Packages.langchain-fireworks`
- `python314Packages.langchain-google-genai`
- `python314Packages.langchain-groq`
- `python314Packages.langchain-huggingface`
- `python314Packages.langchain-mistralai`
- `python314Packages.langchain-mongodb`
- `python314Packages.langchain-ollama`
- `python314Packages.langchain-openai`
- `python314Packages.langchain-perplexity`
- `python314Packages.langchain-tests`
- `python314Packages.langchain-text-splitters`
- `python314Packages.langchain-xai`
- `python314Packages.langchain`
- `python314Packages.langgraph-checkpoint-mongodb`
- `python314Packages.langgraph-checkpoint-postgres`
- `python314Packages.langgraph-checkpoint-sqlite`
- `python314Packages.langgraph-checkpoint`
- `python314Packages.langgraph-cli`
- `python314Packages.langgraph-prebuilt`
- `python314Packages.langgraph-runtime-inmem`
- `python314Packages.langgraph-sdk`
- `python314Packages.langgraph-store-mongodb`
- `python314Packages.langgraph`
- `python314Packages.mlflow-skinny`
- `python314Packages.mlflow-tracing`
- `python314Packages.mlflow`
- `python314Packages.mmcv`
- `python314Packages.mmengine`
- `python314Packages.sagemaker-mlflow`
- `python314Packages.shiny`
- `tests.config-nix-unit`

### `aarch64-darwin`

❌ → ❌ · 5 packages
- `python313Packages.great-tables`
- `python313Packages.langchain-core.tests.pytest`
- `python314Packages.great-tables`
- `python314Packages.langchain-core.tests.pytest`
- `tests.config-nix-unit`

🚫 → 🚫 · 5 packages
- `python313Packages.daft`
- `python313Packages.sphinx-llm`
- `python314Packages.daft`
- `python314Packages.langchain-fireworks`
- `python314Packages.sphinx-llm`

✅ → ✅ · 80 packages
- `langgraph-cli`
- `mlflow-server`
- `open-webui`
- `python313Packages.databricks-sdk`
- `python313Packages.langchain-anthropic`
- `python313Packages.langchain-aws`
- `python313Packages.langchain-azure-dynamic-sessions`
- `python313Packages.langchain-chroma`
- `python313Packages.langchain-classic`
- `python313Packages.langchain-community`
- `python313Packages.langchain-core`
- `python313Packages.langchain-deepseek`
- `python313Packages.langchain-fireworks`
- `python313Packages.langchain-google-genai`
- `python313Packages.langchain-groq`
- `python313Packages.langchain-huggingface`
- `python313Packages.langchain-mistralai`
- `python313Packages.langchain-mongodb`
- `python313Packages.langchain-ollama`
- `python313Packages.langchain-openai`
- `python313Packages.langchain-perplexity`
- `python313Packages.langchain-tests`
- `python313Packages.langchain-text-splitters`
- `python313Packages.langchain-xai`
- `python313Packages.langchain`
- `python313Packages.langgraph-checkpoint-mongodb`
- `python313Packages.langgraph-checkpoint-postgres`
- `python313Packages.langgraph-checkpoint-sqlite`
- `python313Packages.langgraph-checkpoint`
- `python313Packages.langgraph-cli`
- `python313Packages.langgraph-prebuilt`
- `python313Packages.langgraph-runtime-inmem`
- `python313Packages.langgraph-sdk`
- `python313Packages.langgraph-store-mongodb`
- `python313Packages.langgraph`
- `python313Packages.mlflow-skinny`
- `python313Packages.mlflow-tracing`
- `python313Packages.mlflow`
- `python313Packages.mmcv`
- `python313Packages.mmengine`
- `python313Packages.sagemaker-mlflow`
- `python313Packages.shiny`
- `python314Packages.databricks-sdk`
- `python314Packages.langchain-anthropic`
- `python314Packages.langchain-aws`
- `python314Packages.langchain-azure-dynamic-sessions`
- `python314Packages.langchain-chroma`
- `python314Packages.langchain-classic`
- `python314Packages.langchain-community`
- `python314Packages.langchain-core`
- `python314Packages.langchain-deepseek`
- `python314Packages.langchain-google-genai`
- `python314Packages.langchain-groq`
- `python314Packages.langchain-huggingface`
- `python314Packages.langchain-mistralai`
- `python314Packages.langchain-mongodb`
- `python314Packages.langchain-ollama`
- `python314Packages.langchain-openai`
- `python314Packages.langchain-perplexity`
- `python314Packages.langchain-tests`
- `python314Packages.langchain-text-splitters`
- `python314Packages.langchain-xai`
- `python314Packages.langchain`
- `python314Packages.langgraph-checkpoint-mongodb`
- `python314Packages.langgraph-checkpoint-postgres`
- `python314Packages.langgraph-checkpoint-sqlite`
- `python314Packages.langgraph-checkpoint`
- `python314Packages.langgraph-cli`
- `python314Packages.langgraph-prebuilt`
- `python314Packages.langgraph-runtime-inmem`
- `python314Packages.langgraph-sdk`
- `python314Packages.langgraph-store-mongodb`
- `python314Packages.langgraph`
- `python314Packages.mlflow-skinny`
- `python314Packages.mlflow-tracing`
- `python314Packages.mlflow`
- `python314Packages.mmcv`
- `python314Packages.mmengine`
- `python314Packages.sagemaker-mlflow`
- `python314Packages.shiny`

❔ → ❔ · 1 package
- `open-webui.tests.open-webui`
