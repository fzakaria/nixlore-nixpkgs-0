From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langsmith: 0.6.4 -> 0.7.12
Date: Thu, 05 Mar 2026 04:32:46 +0000
Message-ID: <496778.c4002123293@nixpkgs.nixlore.dev>
In-Reply-To: <496778@nixpkgs.nixlore.dev>
References: <496778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496778#issuecomment-4002123293
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496778`
Commit: `d243d3f1de9881a25c8f83821420310bad181974`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist

  :white_check_mark: 146 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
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
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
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
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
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
- python314Packages.langchain-groq
- python314Packages.langchain-groq.dist
- python314Packages.langchain-mistralai
- python314Packages.langchain-mistralai.dist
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
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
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

---

Error logs: `aarch64-darwin`

python313Packages.langchain-google-genai
<pre>E             Omitting 7 identical items, use -vv to show
E             Differing items:
E             {&#x27;grounding_chunks&#x27;: [{&#x27;image&#x27;: None, &#x27;maps&#x27;: None, &#x27;retrieved_context&#x27;: None, &#x27;web&#x27;: {&#x27;domain&#x27;: None, &#x27;title&#x27;: ...
E
E             ...Full output truncated (4 lines hidden), use &#x27;-vv&#x27; to show

tests/unit_tests/test_chat_models.py:1477: AssertionError

----------------------------------------------- benchmark: 1 tests -----------------------------------------------
Name (time in ms)          Min       Max      Mean  StdDev    Median     IQR  Outliers     OPS  Rounds  Iterations
------------------------------------------------------------------------------------------------------------------
test_init_time        182.8217  192.2486  187.7008  3.7742  187.3541  7.2010       3;0  5.3276       6           1
------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
=========================== short test summary info ============================
FAILED tests/unit_tests/test_chat_models.py::test_response_to_result_grounding_metadata[raw_response0-expected_grounding_metadata0] - AssertionError: assert {&#x27;google_maps...s&#x27;: None, ...} == {&#x27;google_maps...a&#x27;...
================= 1 failed, 248 passed, 2 deselected in 5.72s ==================</pre>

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
/nix/var/nix/b/6jq0mhg0zdz8ywzd0nqjpgp8a9/source/libs/partners/huggingface/dist /nix/var/nix/b/6jq0mhg0zdz8ywzd0nqjpgp8a9/source/libs/partners/huggingface
Unpacking to: unpacked/langchain_huggingface-1.2.0...OK
Repacking wheel as ./langchain_huggingface-1.2.0-py3-none-any.whl...OK
/nix/var/nix/b/6jq0mhg0zdz8ywzd0nqjpgp8a9/source/libs/partners/huggingface
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_huggingface-1.2.0-py3-none-any.whl
  - huggingface-hub&lt;1.0.0,&gt;=0.33.4 not satisfied by version 1.4.1</pre>

python314Packages.langchain-google-genai
<pre>    VersionedUnionType = Union[builtin_types.UnionType, _UnionGenericAlias]

../../../../../../../store/23y0fn08mfl7zz88fa68ljl1ys2l32sb-python3.14-langchain-core-1.2.12/lib/python3.14/site-packages/langchain_core/_api/deprecation.py:25
  /nix/store/23y0fn08mfl7zz88fa68ljl1ys2l32sb-python3.14-langchain-core-1.2.12/lib/python3.14/site-packages/langchain_core/_api/deprecation.py:25: UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3.14 or greater.
    from pydantic.v1.fields import FieldInfo as FieldInfoV1

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html

----------------------------------------------- benchmark: 1 tests -----------------------------------------------
Name (time in ms)          Min       Max      Mean  StdDev    Median     IQR  Outliers     OPS  Rounds  Iterations
------------------------------------------------------------------------------------------------------------------
test_init_time        176.4359  190.7505  184.1301  4.9294  184.2933  5.6162       2;0  5.4309       6           1
------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
=========================== short test summary info ============================
FAILED tests/unit_tests/test_chat_models.py::test_response_to_result_grounding_metadata[raw_response0-expected_grounding_metadata0] - AssertionError: assert {&#x27;google_maps...s&#x27;: None, ...} == {&#x27;google_maps...a&#x27;...
=========== 1 failed, 248 passed, 2 deselected, 2 warnings in 5.82s ============</pre>

python314Packages.langchain-huggingface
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
/nix/var/nix/b/0sy2gvaa4jqdl6dmp834ra6rn3/source/libs/partners/huggingface/dist /nix/var/nix/b/0sy2gvaa4jqdl6dmp834ra6rn3/source/libs/partners/huggingface
Unpacking to: unpacked/langchain_huggingface-1.2.0...OK
Repacking wheel as ./langchain_huggingface-1.2.0-py3-none-any.whl...OK
/nix/var/nix/b/0sy2gvaa4jqdl6dmp834ra6rn3/source/libs/partners/huggingface
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_huggingface-1.2.0-py3-none-any.whl
  - huggingface-hub&lt;1.0.0,&gt;=0.33.4 not satisfied by version 1.4.1</pre>
