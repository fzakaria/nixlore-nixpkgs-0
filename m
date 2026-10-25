From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlmodel: 0.0.42 -> 0.0.48
Date: Sun, 25 Oct 2026 02:55:16 +0000
Message-ID: <578478.c6392684208@nixpkgs.nixlore.dev>
In-Reply-To: <578478@nixpkgs.nixlore.dev>
References: <578478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578478#issuecomment-6392684208
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 578478`
Commit: [`8810d61b95dec18cf4aa31176cbd96c46a1b5450`](https://github.com/NixOS/nixpkgs/commit/8810d61b95dec18cf4aa31176cbd96c46a1b5450) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8810d61b95dec18cf4aa31176cbd96c46a1b5450..pull/578478/head))
Merge: [`cb9d62be202fda02b38a251a31ebe8ed5f50b37a`](https://github.com/NixOS/nixpkgs/commit/cb9d62be202fda02b38a251a31ebe8ed5f50b37a)

Triggered by @fabaff (116184)
Logs: https://github.com/fabaff/nixpkgs-review-gha/actions/runs/40132030160/attempts/1

---
### `x86_64-linux`
:x: 19 packages failed to build:

- python313Packages.mmcv
- python313Packages.reflex
- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python314Packages.mmcv
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- snakemake
- python314Packages.reflex
- python314Packages.snakemake-storage-plugin-xrootd
:white_check_mark: 65 packages built:

- leet-helix
- langgraph-cli
- mlflow-server
- python313Packages.databricks-sdk
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.langchain
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmengine
- python313Packages.nemo-relay
- python313Packages.pgvector
- python313Packages.sagemaker-mlflow
- python313Packages.sqlalchemy-file
- python313Packages.sqlmodel
- python313Packages.starlette-admin
- python313Packages.llama-index-vector-stores-postgres
- python314Packages.databricks-sdk
- python314Packages.langchain
- python313Packages.daft
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.daft
- python314Packages.mmengine
- python314Packages.nemo-relay
- python314Packages.pgvector
- python314Packages.sagemaker-mlflow
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.sqlalchemy-file
- python314Packages.sqlmodel
- python314Packages.starlette-admin

---
### `aarch64-linux`
:x: 19 packages failed to build:

- python313Packages.mmcv
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.reflex
- python314Packages.mmcv
- python314Packages.reflex
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake-storage-plugin-xrootd
- snakemake
- python314Packages.snakemake-storage-plugin-fs
:white_check_mark: 65 packages built:

- leet-helix
- langgraph-cli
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
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- mlflow-server
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.daft
- python313Packages.nemo-relay
- python313Packages.pgvector
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python313Packages.sqlalchemy-file
- python313Packages.sqlmodel
- python313Packages.starlette-admin
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.langchain-classic
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.mmengine
- python314Packages.nemo-relay
- python314Packages.pgvector
- python314Packages.sagemaker-mlflow
- python314Packages.daft
- python314Packages.sqlalchemy-file
- python314Packages.sqlmodel
- python314Packages.starlette-admin

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 15 packages failed to build:

- python313Packages.reflex
- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python314Packages.reflex
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- snakemake
:white_check_mark: 7 packages built:

- leet-helix
- python313Packages.sqlalchemy-file
- python313Packages.sqlmodel
- python313Packages.starlette-admin
- python314Packages.sqlalchemy-file
- python314Packages.sqlmodel
- python314Packages.starlette-admin
