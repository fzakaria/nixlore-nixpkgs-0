From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-core: 1.1.3 -> 1.2.2
Date: Wed, 17 Dec 2025 16:43:24 +0000
Message-ID: <471570.c3666211280@nixpkgs.nixlore.dev>
In-Reply-To: <471570@nixpkgs.nixlore.dev>
References: <471570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471570#issuecomment-3666211280
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471570`
Commit: `581dc439883abeed3b3c8adb3b8e95e99faf2bc0`

---
### `aarch64-darwin`

  :x: 46 packages failed to build:

- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.executorch
- python312Packages.executorch.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 118 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-classic
- python312Packages.langchain-classic.dist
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
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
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
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.langgraph.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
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
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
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
- python313Packages.shiny
- python313Packages.shiny.dist

---

Error logs: `aarch64-darwin`

python313Packages.langchain
<pre>
        # Expected delays: 0.1 + 0.1 = 0.2 seconds (constant)
        assert elapsed &gt;= 0.15, f&quot;Expected at least 0.15s, got {elapsed}s&quot;
&gt;       assert elapsed &lt; 0.5, f&quot;Expected less than 0.5s (exponential would be longer), got {elapsed}s&quot;
E       AssertionError: Expected less than 0.5s (exponential would be longer), got 0.5012531280517578s
E       assert 0.5012531280517578 &lt; 0.5

tests/unit_tests/agents/middleware/implementations/test_tool_retry.py:628: AssertionError
--------------------------- snapshot report summary ----------------------------
22 snapshots passed.
============================= slowest 5 durations ==============================
1.17s call     tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_shutdown_command_failure_logged
1.10s call     tests/unit_tests/agents/middleware/implementations/test_tool_retry.py::test_tool_retry_backoff_timing
1.07s call     tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_startup_command_failure
0.94s call     tests/unit_tests/agents/middleware/implementations/test_model_retry.py::test_model_retry_backoff_timing
0.73s call     tests/unit_tests/agents/middleware/implementations/test_model_retry.py::test_model_retry_async_backoff_timing
=========================== short test summary info ============================
FAILED tests/unit_tests/agents/middleware/implementations/test_tool_retry.py::test_tool_retry_constant_backoff - AssertionError: Expected less than 0.5s (exponential would be longer), got 0.5012531280517578s
assert 0.5012531280517578 &lt; 0.5
=========== 1 failed, 611 passed, 15 skipped, 3 deselected in 12.86s ===========</pre>
