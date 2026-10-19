From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: 1.12.2 -> 1.13.0
Date: Mon, 19 Oct 2026 23:47:17 +0000
Message-ID: <575792.c6279867472@nixpkgs.nixlore.dev>
In-Reply-To: <575792@nixpkgs.nixlore.dev>
References: <575792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575792#issuecomment-6279867472
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 943bc69786ef5d61a7c953dd7fc3c02fd0c9f1dc → b5ff7125151b53959c990395b4250a9b48b85f70

Expand this for a reproducible command.
```sh
npb --base 943bc69786ef5d61a7c953dd7fc3c02fd0c9f1dc --head 50886b406b6732b2ba8d29cd1c450dbee13e6ff2 --patch 50886b406b6732b2ba8d29cd1c450dbee13e6ff2...b5ff7125151b53959c990395b4250a9b48b85f70 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 2 packages
- `glitchtip.tests.glitchtip`
- `open-webui`

🚫 → 🚫 · 5 packages
- `open-webui.tests.open-webui`
- `python313Packages.mmcv`
- `python313Packages.mmengine`
- `python314Packages.mmcv`
- `python314Packages.mmengine`

✅ → ✅ · 64 packages
- `glitchtip`
- `langgraph-cli`
- `mlflow-server`
- `python313Packages.daft`
- `python313Packages.databricks-sdk`
- `python313Packages.django-vcache`
- `python313Packages.fish-audio-sdk`
- `python313Packages.langchain-anthropic`
- `python313Packages.langchain-aws`
- `python313Packages.langchain-azure-dynamic-sessions`
- `python313Packages.langchain-classic`
- `python313Packages.langchain-community`
- `python313Packages.langchain-deepseek`
- `python313Packages.langchain-mongodb`
- `python313Packages.langchain-openai`
- `python313Packages.langchain-sail`
- `python313Packages.langchain-xai`
- `python313Packages.langchain`
- `python313Packages.langgraph-checkpoint-mongodb`
- `python313Packages.langgraph-checkpoint-postgres`
- `python313Packages.langgraph-checkpoint-sqlite`
- `python313Packages.langgraph-checkpoint`
- `python313Packages.langgraph-cli`
- `python313Packages.langgraph-prebuilt`
- `python313Packages.langgraph-runtime-inmem`
- `python313Packages.langgraph-store-mongodb`
- `python313Packages.langgraph`
- `python313Packages.mlflow-skinny`
- `python313Packages.mlflow-tracing`
- `python313Packages.mlflow`
- `python313Packages.nemo-relay`
- `python313Packages.ormsgpack`
- `python313Packages.sagemaker-mlflow`
- `python314Packages.daft`
- `python314Packages.databricks-sdk`
- `python314Packages.django-vcache`
- `python314Packages.fish-audio-sdk`
- `python314Packages.langchain-anthropic`
- `python314Packages.langchain-aws`
- `python314Packages.langchain-azure-dynamic-sessions`
- `python314Packages.langchain-classic`
- `python314Packages.langchain-community`
- `python314Packages.langchain-deepseek`
- `python314Packages.langchain-mongodb`
- `python314Packages.langchain-openai`
- `python314Packages.langchain-sail`
- `python314Packages.langchain-xai`
- `python314Packages.langchain`
- `python314Packages.langgraph-checkpoint-mongodb`
- `python314Packages.langgraph-checkpoint-postgres`
- `python314Packages.langgraph-checkpoint-sqlite`
- `python314Packages.langgraph-checkpoint`
- `python314Packages.langgraph-cli`
- `python314Packages.langgraph-prebuilt`
- `python314Packages.langgraph-runtime-inmem`
- `python314Packages.langgraph-store-mongodb`
- `python314Packages.langgraph`
- `python314Packages.mlflow-skinny`
- `python314Packages.mlflow-tracing`
- `python314Packages.mlflow`
- `python314Packages.nemo-relay`
- `python314Packages.ormsgpack`
- `python314Packages.sagemaker-mlflow`
- `tests.home-assistant-components.fish_audio`

### `aarch64-linux`

❌ → ❌ · 2 packages
- `glitchtip.tests.glitchtip`
- `open-webui`

🚫 → 🚫 · 5 packages
- `open-webui.tests.open-webui`
- `python313Packages.mmcv`
- `python313Packages.mmengine`
- `python314Packages.mmcv`
- `python314Packages.mmengine`

✅ → ✅ · 64 packages
- `glitchtip`
- `langgraph-cli`
- `mlflow-server`
- `python313Packages.daft`
- `python313Packages.databricks-sdk`
- `python313Packages.django-vcache`
- `python313Packages.fish-audio-sdk`
- `python313Packages.langchain-anthropic`
- `python313Packages.langchain-aws`
- `python313Packages.langchain-azure-dynamic-sessions`
- `python313Packages.langchain-classic`
- `python313Packages.langchain-community`
- `python313Packages.langchain-deepseek`
- `python313Packages.langchain-mongodb`
- `python313Packages.langchain-openai`
- `python313Packages.langchain-sail`
- `python313Packages.langchain-xai`
- `python313Packages.langchain`
- `python313Packages.langgraph-checkpoint-mongodb`
- `python313Packages.langgraph-checkpoint-postgres`
- `python313Packages.langgraph-checkpoint-sqlite`
- `python313Packages.langgraph-checkpoint`
- `python313Packages.langgraph-cli`
- `python313Packages.langgraph-prebuilt`
- `python313Packages.langgraph-runtime-inmem`
- `python313Packages.langgraph-store-mongodb`
- `python313Packages.langgraph`
- `python313Packages.mlflow-skinny`
- `python313Packages.mlflow-tracing`
- `python313Packages.mlflow`
- `python313Packages.nemo-relay`
- `python313Packages.ormsgpack`
- `python313Packages.sagemaker-mlflow`
- `python314Packages.daft`
- `python314Packages.databricks-sdk`
- `python314Packages.django-vcache`
- `python314Packages.fish-audio-sdk`
- `python314Packages.langchain-anthropic`
- `python314Packages.langchain-aws`
- `python314Packages.langchain-azure-dynamic-sessions`
- `python314Packages.langchain-classic`
- `python314Packages.langchain-community`
- `python314Packages.langchain-deepseek`
- `python314Packages.langchain-mongodb`
- `python314Packages.langchain-openai`
- `python314Packages.langchain-sail`
- `python314Packages.langchain-xai`
- `python314Packages.langchain`
- `python314Packages.langgraph-checkpoint-mongodb`
- `python314Packages.langgraph-checkpoint-postgres`
- `python314Packages.langgraph-checkpoint-sqlite`
- `python314Packages.langgraph-checkpoint`
- `python314Packages.langgraph-cli`
- `python314Packages.langgraph-prebuilt`
- `python314Packages.langgraph-runtime-inmem`
- `python314Packages.langgraph-store-mongodb`
- `python314Packages.langgraph`
- `python314Packages.mlflow-skinny`
- `python314Packages.mlflow-tracing`
- `python314Packages.mlflow`
- `python314Packages.nemo-relay`
- `python314Packages.ormsgpack`
- `python314Packages.sagemaker-mlflow`
- `tests.home-assistant-components.fish_audio`

### `aarch64-darwin`

❌ → ❌ · 1 package
- `open-webui`

🚫 → 🚫 · 7 packages
- `open-webui.tests.open-webui`
- `python313Packages.daft`
- `python313Packages.mmcv`
- `python313Packages.mmengine`
- `python314Packages.daft`
- `python314Packages.mmcv`
- `python314Packages.mmengine`

✅ → ✅ · 60 packages
- `langgraph-cli`
- `mlflow-server`
- `python313Packages.databricks-sdk`
- `python313Packages.django-vcache`
- `python313Packages.fish-audio-sdk`
- `python313Packages.langchain-anthropic`
- `python313Packages.langchain-aws`
- `python313Packages.langchain-azure-dynamic-sessions`
- `python313Packages.langchain-classic`
- `python313Packages.langchain-community`
- `python313Packages.langchain-deepseek`
- `python313Packages.langchain-mongodb`
- `python313Packages.langchain-openai`
- `python313Packages.langchain-sail`
- `python313Packages.langchain-xai`
- `python313Packages.langchain`
- `python313Packages.langgraph-checkpoint-mongodb`
- `python313Packages.langgraph-checkpoint-postgres`
- `python313Packages.langgraph-checkpoint-sqlite`
- `python313Packages.langgraph-checkpoint`
- `python313Packages.langgraph-cli`
- `python313Packages.langgraph-prebuilt`
- `python313Packages.langgraph-runtime-inmem`
- `python313Packages.langgraph-store-mongodb`
- `python313Packages.langgraph`
- `python313Packages.mlflow-skinny`
- `python313Packages.mlflow-tracing`
- `python313Packages.mlflow`
- `python313Packages.nemo-relay`
- `python313Packages.ormsgpack`
- `python313Packages.sagemaker-mlflow`
- `python314Packages.databricks-sdk`
- `python314Packages.django-vcache`
- `python314Packages.fish-audio-sdk`
- `python314Packages.langchain-anthropic`
- `python314Packages.langchain-aws`
- `python314Packages.langchain-azure-dynamic-sessions`
- `python314Packages.langchain-classic`
- `python314Packages.langchain-community`
- `python314Packages.langchain-deepseek`
- `python314Packages.langchain-mongodb`
- `python314Packages.langchain-openai`
- `python314Packages.langchain-sail`
- `python314Packages.langchain-xai`
- `python314Packages.langchain`
- `python314Packages.langgraph-checkpoint-mongodb`
- `python314Packages.langgraph-checkpoint-postgres`
- `python314Packages.langgraph-checkpoint-sqlite`
- `python314Packages.langgraph-checkpoint`
- `python314Packages.langgraph-cli`
- `python314Packages.langgraph-prebuilt`
- `python314Packages.langgraph-runtime-inmem`
- `python314Packages.langgraph-store-mongodb`
- `python314Packages.langgraph`
- `python314Packages.mlflow-skinny`
- `python314Packages.mlflow-tracing`
- `python314Packages.mlflow`
- `python314Packages.nemo-relay`
- `python314Packages.ormsgpack`
- `python314Packages.sagemaker-mlflow`
