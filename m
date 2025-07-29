From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}: 250730 update
Date: Tue, 29 Jul 2025 17:41:42 +0000
Message-ID: <427212.c3133455857@nixpkgs.nixlore.dev>
In-Reply-To: <427212@nixpkgs.nixlore.dev>
References: <427212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427212#issuecomment-3133455857
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427212`
Commit: `1cea994d2be7fb016b77d13546dd0337eaf99ab2`

---
### `aarch64-darwin`

  :x: 34 packages failed to build:

- mlflow-server
- mlflow-server.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

  :white_check_mark: 104 packages built:

- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.langchain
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
- python312Packages.langgraph-sdk
- python312Packages.langgraph-sdk.dist
- python312Packages.langgraph.dist
- python312Packages.ormsgpack
- python312Packages.ormsgpack.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.langchain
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
- python313Packages.langgraph-sdk
- python313Packages.langgraph-sdk.dist
- python313Packages.langgraph.dist
- python313Packages.ormsgpack
- python313Packages.ormsgpack.dist
- python313Packages.shiny
- python313Packages.shiny.dist

---

Error logs: `aarch64-darwin`

python312Packages.langchain-anthropic
<pre> - Adding langchain_anthropic/__init__.py -> langchain_anthropic/__init__.py
 - Adding langchain_anthropic/_client_utils.py -> langchain_anthropic/_client_utils.py
 - Adding langchain_anthropic/chat_models.py -> langchain_anthropic/chat_models.py
 - Adding langchain_anthropic/experimental.py -> langchain_anthropic/experimental.py
 - Adding langchain_anthropic/llms.py -> langchain_anthropic/llms.py
 - Adding langchain_anthropic/output_parsers.py -> langchain_anthropic/output_parsers.py
 - Adding langchain_anthropic/py.typed -> langchain_anthropic/py.typed
 - Adding langchain_anthropic-0.3.17.dist-info/RECORD -> langchain_anthropic-0.3.17.dist-info/RECORD
Successfully built langchain_anthropic-0.3.17-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-python3.12-langchain-anthropic-0.3.17.drv-0/source/libs/partners/anthropic/dist /private/tmp/nix-build-python3.12-langchain-anthropic-0.3.17.drv-0/source/libs/partners/anthropic
Unpacking to: unpacked/langchain_anthropic-0.3.17...OK
Repacking wheel as ./langchain_anthropic-0.3.17-py3-none-any.whl...OK
/private/tmp/nix-build-python3.12-langchain-anthropic-0.3.17.drv-0/source/libs/partners/anthropic
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_anthropic-0.3.17-py3-none-any.whl
  - anthropic<1,>=0.57.0 not satisfied by version 0.55.0</pre>

python312Packages.langchain-openai
<pre>benchmark: 5.1.0 (defaults: timer=time.perf_counter disable_gc=False min_rounds=5 min_time=0.000005 max_time=1.0 calibration_precision=10 warmup=False warmup_iterations=100000)
rootdir: /private/tmp/nix-build-python3.12-langchain-openai-0.3.28.drv-0/source/libs/partners/openai
configfile: pyproject.toml
plugins: anyio-4.9.0, langsmith-0.3.45, asyncio-0.26.0, benchmark-5.1.0, codspeed-3.2.0, recording-0.13.4, socket-0.7.0, syrupy-4.9.1, cov-nixpkgs-stub-1.0.0, mock-3.14.1, requests-mock-1.12.1
asyncio: mode=Mode.AUTO, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ...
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
======================= 37 deselected, 1 error in 0.56s ========================</pre>

python313Packages.langchain-anthropic
<pre> - Adding langchain_anthropic/__init__.py -> langchain_anthropic/__init__.py
 - Adding langchain_anthropic/_client_utils.py -> langchain_anthropic/_client_utils.py
 - Adding langchain_anthropic/chat_models.py -> langchain_anthropic/chat_models.py
 - Adding langchain_anthropic/experimental.py -> langchain_anthropic/experimental.py
 - Adding langchain_anthropic/llms.py -> langchain_anthropic/llms.py
 - Adding langchain_anthropic/output_parsers.py -> langchain_anthropic/output_parsers.py
 - Adding langchain_anthropic/py.typed -> langchain_anthropic/py.typed
 - Adding langchain_anthropic-0.3.17.dist-info/RECORD -> langchain_anthropic-0.3.17.dist-info/RECORD
Successfully built langchain_anthropic-0.3.17-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-python3.13-langchain-anthropic-0.3.17.drv-0/source/libs/partners/anthropic/dist /private/tmp/nix-build-python3.13-langchain-anthropic-0.3.17.drv-0/source/libs/partners/anthropic
Unpacking to: unpacked/langchain_anthropic-0.3.17...OK
Repacking wheel as ./langchain_anthropic-0.3.17-py3-none-any.whl...OK
/private/tmp/nix-build-python3.13-langchain-anthropic-0.3.17.drv-0/source/libs/partners/anthropic
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_anthropic-0.3.17-py3-none-any.whl
  - anthropic<1,>=0.57.0 not satisfied by version 0.55.0</pre>

python313Packages.langchain-openai
<pre>configfile: pyproject.toml
plugins: anyio-4.9.0, langsmith-0.3.45, asyncio-0.26.0, benchmark-5.1.0, codspeed-3.2.0, recording-0.13.4, socket-0.7.0, syrupy-4.9.1, cov-nixpkgs-stub-1.0.0, mock-3.14.1, requests-mock-1.12.1
asyncio: mode=Mode.AUTO, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ...
collecting 5 items
collecting 177 items / 1 error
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
======================= 37 deselected, 1 error in 1.33s ========================</pre>
