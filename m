From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgvector: 0.8.4 -> 0.8.5
Date: Tue, 14 Jul 2026 06:52:56 +0000
Message-ID: <541708.c4966214835@nixpkgs.nixlore.dev>
In-Reply-To: <541708@nixpkgs.nixlore.dev>
References: <541708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541708#issuecomment-4966214835
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541708`
Commit: `9b2567d84a182035ee4372321b63593e92ce823f`

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- discourse
- discourseAllPlugins
- mlflow-server
- python313Packages.daft
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python313Packages.txtai
- python314Packages.daft
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- python314Packages.txtai

  :white_check_mark: 51 packages built:

- langgraph-cli (python314Packages.langgraph-cli)
- open-webui
- postgresql14Packages.pgvector
- postgresql15Packages.pgvector
- postgresql16Packages.pgvector
- postgresql17Packages.pgvector
- postgresqlPackages.pgvector (postgresql18Packages.pgvector)
- postgresql19Packages.pgvector
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.pgvector
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.pgvector

---
### `aarch64-linux`

  :x: 15 packages failed to build:

- discourse
- discourseAllPlugins
- mlflow-server
- python313Packages.daft
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python313Packages.txtai
- python314Packages.daft
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- python314Packages.txtai

  :white_check_mark: 51 packages built:

- langgraph-cli (python314Packages.langgraph-cli)
- open-webui
- postgresql14Packages.pgvector
- postgresql15Packages.pgvector
- postgresql16Packages.pgvector
- postgresql17Packages.pgvector
- postgresqlPackages.pgvector (postgresql18Packages.pgvector)
- postgresql19Packages.pgvector
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.pgvector
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.pgvector

---
### `aarch64-darwin`

  :white_check_mark: 6 packages built:

- postgresql14Packages.pgvector
- postgresql15Packages.pgvector
- postgresql16Packages.pgvector
- postgresql17Packages.pgvector
- postgresqlPackages.pgvector (postgresql18Packages.pgvector)
- postgresql19Packages.pgvector
