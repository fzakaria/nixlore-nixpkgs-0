From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uuid-utils: 0.14.0 -> 0.14.1
Date: Fri, 27 Feb 2026 05:27:15 +0000
Message-ID: <494550.c3970880530@nixpkgs.nixlore.dev>
In-Reply-To: <494550@nixpkgs.nixlore.dev>
References: <494550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494550#issuecomment-3970880530
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494550`
Commit: `fd05fd1282907eea5f09a5d9f0e2bb537f107dc9`

---
### `x86_64-linux`

  :x: 66 packages failed to build:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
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
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.langchain-mistralai
- python314Packages.langchain-mistralai.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist

  :white_check_mark: 96 packages built:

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
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.uuid-utils
- python313Packages.uuid-utils.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-core
- python314Packages.langchain-core.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-fireworks
- python314Packages.langchain-fireworks.dist
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- python314Packages.langchain-groq
- python314Packages.langchain-groq.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langchain-ollama
- python314Packages.langchain-ollama.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-perplexity
- python314Packages.langchain-perplexity.dist
- python314Packages.langchain-tests
- python314Packages.langchain-tests.dist
- python314Packages.langchain-text-splitters
- python314Packages.langchain-text-splitters.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-checkpoint-sqlite.dist
- python314Packages.langgraph-checkpoint.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.langgraph.dist
- python314Packages.langsmith
- python314Packages.langsmith.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.uuid-utils
- python314Packages.uuid-utils.dist

---

Error logs: `x86_64-linux`

python313Packages.langchain-huggingface
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built langchain_huggingface-1.2.0-py3-none-any.whl
Finished creating a wheel...
/build/source/libs/partners/huggingface/dist /build/source/libs/partners/huggingface
Unpacking to: unpacked/langchain_huggingface-1.2.0...OK
Repacking wheel as ./langchain_huggingface-1.2.0-py3-none-any.whl...OK
/build/source/libs/partners/huggingface
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_huggingface-1.2.0-py3-none-any.whl
  - huggingface-hub&lt;1.0.0,&gt;=0.33.4 not satisfied by version 1.4.1</pre>

python313Packages.langchain-mistralai
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html

-------------------------------------------- benchmark: 1 tests --------------------------------------------
Name (time in ms)        Min     Max    Mean  StdDev  Median     IQR  Outliers       OPS  Rounds  Iterations
------------------------------------------------------------------------------------------------------------
test_init_time        1.4167  2.7149  1.4491  0.0746  1.4412  0.0168      8;28  690.0886     570           1
------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
4.00s call     tests/unit_tests/test_chat_models.py::test_retry_with_failure_then_success
1.83s call     tests/unit_tests/test_standard.py::TestMistralStandard::test_init_time
1.06s call     tests/unit_tests/test_embeddings.py::test_mistral_init

(2 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/unit_tests/test_embeddings.py::test_mistral_init - RuntimeError: Cannot send a request, as the client has been closed.
====== 1 failed, 27 passed, 1 skipped, 3 deselected, 7 warnings in 7.25s =======</pre>

python314Packages.langchain-mistralai
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html

-------------------------------------------- benchmark: 1 tests --------------------------------------------
Name (time in ms)        Min     Max    Mean  StdDev  Median     IQR  Outliers       OPS  Rounds  Iterations
------------------------------------------------------------------------------------------------------------
test_init_time        1.4301  1.9218  1.4788  0.0373  1.4728  0.0260     40;20  676.2024     571           1
------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
4.00s call     tests/unit_tests/test_chat_models.py::test_retry_with_failure_then_success
1.85s call     tests/unit_tests/test_standard.py::TestMistralStandard::test_init_time
1.08s call     tests/unit_tests/test_embeddings.py::test_mistral_init

(2 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/unit_tests/test_embeddings.py::test_mistral_init - RuntimeError: Cannot send a request, as the client has been closed.
====== 1 failed, 27 passed, 1 skipped, 3 deselected, 18 warnings in 7.31s ======</pre>

python314Packages.langgraph-checkpoint-mongodb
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
Successfully built langgraph_checkpoint_mongodb-0.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langgraph_checkpoint_mongodb-0.3.0-py3-none-any.whl
  - pymongo&lt;4.16,&gt;=4.12 not satisfied by version 4.16.0</pre>
