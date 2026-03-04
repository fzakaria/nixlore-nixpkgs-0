From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: 0.79.0 -> 0.84.0
Date: Wed, 04 Mar 2026 18:15:09 +0000
Message-ID: <496430.c3999285975@nixpkgs.nixlore.dev>
In-Reply-To: <496430@nixpkgs.nixlore.dev>
References: <496430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496430#issuecomment-3999285975
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496430`
Commit: `8643fd4ce4b75605d8543d490fd7a1141da66a2a`

---
### `aarch64-darwin`

  :x: 22 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- python313Packages.chatlas
- python313Packages.chatlas.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index
- python313Packages.llama-index.dist
- python314Packages.chatlas
- python314Packages.chatlas.dist
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- seagoat
- seagoat.dist

  :white_check_mark: 211 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat.dist
- gpt-cli
- gpt-cli.dist
- ha-mcp
- ha-mcp.dist
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mcp-nixos
- mcp-nixos.dist
- mlflow-server
- mlflow-server.dist
- oterm
- oterm.dist
- pentestgpt
- pentestgpt.dist
- python313Packages.anthropic
- python313Packages.anthropic.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.http-snapshot
- python313Packages.http-snapshot.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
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
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python313Packages.posthog
- python313Packages.posthog.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.anthropic
- python314Packages.anthropic.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.http-snapshot
- python314Packages.http-snapshot.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.jupysql-plugin.dist
- python314Packages.jupysql.dist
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
- python314Packages.llm-anthropic
- python314Packages.llm-anthropic.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.ploomber-core
- python314Packages.ploomber-core.dist
- python314Packages.posthog
- python314Packages.posthog.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- shell-gpt
- shell-gpt.dist
- tftui
- tftui.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

python313Packages.chatlas
<pre>FAILED tests/test_provider_mistral.py::test_mistral_simple_streaming_request - openai.AuthenticationError: Error code: 401 - {&#x27;detail&#x27;: &#x27;Unauthorized&#x27;}
FAILED tests/test_provider_mistral.py::test_mistral_respects_turns_interface - openai.AuthenticationError: Error code: 401 - {&#x27;detail&#x27;: &#x27;Unauthorized&#x27;}
FAILED tests/test_provider_mistral.py::test_data_extraction - openai.AuthenticationError: Error code: 401 - {&#x27;detail&#x27;: &#x27;Unauthorized&#x27;}
FAILED tests/test_provider_mistral.py::test_mistral_model_list - openai.AuthenticationError: Error code: 401 - {&#x27;detail&#x27;: &#x27;Unauthorized&#x27;}
FAILED tests/test_provider_openai_completions.py::test_openai_simple_request - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_simple_streaming_request - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_respects_turns_interface - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_tool_variations - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_tool_variations_async - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_data_extraction - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_images - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_logprobs - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_pdf - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_list_models - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openrouter.py::test_openrouter_simple_request - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Missin...
FAILED tests/test_provider_openrouter.py::test_openrouter_simple_streaming_request - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Missin...
FAILED tests/test_provider_openrouter.py::test_openrouter_tool_variations - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Missin...
FAILED tests/test_provider_openrouter.py::test_data_extraction - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Missin...
FAILED tests/test_provider_openrouter.py::test_openrouter_images - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Missin...
=== 57 failed, 168 passed, 10 skipped, 72 deselected, 79 warnings in 38.02s ====</pre>

python313Packages.langchain-google-genai
<pre>E             Omitting 7 identical items, use -vv to show
E             Differing items:
E             {&#x27;grounding_chunks&#x27;: [{&#x27;image&#x27;: None, &#x27;maps&#x27;: None, &#x27;retrieved_context&#x27;: None, &#x27;web&#x27;: {&#x27;domain&#x27;: None, &#x27;title&#x27;: ...
E
E             ...Full output truncated (4 lines hidden), use &#x27;-vv&#x27; to show

tests/unit_tests/test_chat_models.py:1477: AssertionError

------------------------------------------------ benchmark: 1 tests ------------------------------------------------
Name (time in ms)          Min       Max      Mean   StdDev    Median      IQR  Outliers     OPS  Rounds  Iterations
--------------------------------------------------------------------------------------------------------------------
test_init_time        494.5110  609.8096  560.0569  42.1179  562.6828  44.9278       2;0  1.7855       5           1
--------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
=========================== short test summary info ============================
FAILED tests/unit_tests/test_chat_models.py::test_response_to_result_grounding_metadata[raw_response0-expected_grounding_metadata0] - AssertionError: assert {&#x27;google_maps...s&#x27;: None, ...} == {&#x27;google_maps...a&#x27;...
================= 1 failed, 248 passed, 2 deselected in 14.31s =================</pre>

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
/nix/var/nix/b/64a1fanz3rr8qb5qr61r6x2j76/source/libs/partners/huggingface/dist /nix/var/nix/b/64a1fanz3rr8qb5qr61r6x2j76/source/libs/partners/huggingface
Unpacking to: unpacked/langchain_huggingface-1.2.0...OK
Repacking wheel as ./langchain_huggingface-1.2.0-py3-none-any.whl...OK
/nix/var/nix/b/64a1fanz3rr8qb5qr61r6x2j76/source/libs/partners/huggingface
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_huggingface-1.2.0-py3-none-any.whl
  - huggingface-hub&lt;1.0.0,&gt;=0.33.4 not satisfied by version 1.4.1</pre>

python314Packages.chatlas
<pre>FAILED tests/test_provider_mistral.py::test_mistral_simple_streaming_request - openai.AuthenticationError: Error code: 401 - {&#x27;detail&#x27;: &#x27;Unauthorized&#x27;}
FAILED tests/test_provider_mistral.py::test_mistral_respects_turns_interface - openai.AuthenticationError: Error code: 401 - {&#x27;detail&#x27;: &#x27;Unauthorized&#x27;}
FAILED tests/test_provider_mistral.py::test_data_extraction - openai.AuthenticationError: Error code: 401 - {&#x27;detail&#x27;: &#x27;Unauthorized&#x27;}
FAILED tests/test_provider_mistral.py::test_mistral_model_list - openai.AuthenticationError: Error code: 401 - {&#x27;detail&#x27;: &#x27;Unauthorized&#x27;}
FAILED tests/test_provider_openai_completions.py::test_openai_simple_request - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_simple_streaming_request - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_respects_turns_interface - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_tool_variations - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_tool_variations_async - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_data_extraction - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_images - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_logprobs - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_pdf - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openai_completions.py::test_openai_list_models - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Incorr...
FAILED tests/test_provider_openrouter.py::test_openrouter_simple_request - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Missin...
FAILED tests/test_provider_openrouter.py::test_openrouter_simple_streaming_request - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Missin...
FAILED tests/test_provider_openrouter.py::test_openrouter_tool_variations - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Missin...
FAILED tests/test_provider_openrouter.py::test_data_extraction - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Missin...
FAILED tests/test_provider_openrouter.py::test_openrouter_images - openai.AuthenticationError: Error code: 401 - {&#x27;error&#x27;: {&#x27;message&#x27;: &#x27;Missin...
=== 57 failed, 168 passed, 10 skipped, 72 deselected, 80 warnings in 31.31s ====</pre>

python314Packages.langchain-google-genai
<pre>    VersionedUnionType = Union[builtin_types.UnionType, _UnionGenericAlias]

../../../../../../../store/8nrv1rbphl5vady05pag7i0w2n05fikx-python3.14-langchain-core-1.2.12/lib/python3.14/site-packages/langchain_core/_api/deprecation.py:25
  /nix/store/8nrv1rbphl5vady05pag7i0w2n05fikx-python3.14-langchain-core-1.2.12/lib/python3.14/site-packages/langchain_core/_api/deprecation.py:25: UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3.14 or greater.
    from pydantic.v1.fields import FieldInfo as FieldInfoV1

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html

------------------------------------------------ benchmark: 1 tests -----------------------------------------------
Name (time in ms)          Min       Max      Mean  StdDev    Median      IQR  Outliers     OPS  Rounds  Iterations
-------------------------------------------------------------------------------------------------------------------
test_init_time        172.2730  185.9820  178.1127  6.1537  175.0916  11.5679       2;0  5.6144       6           1
-------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
=========================== short test summary info ============================
FAILED tests/unit_tests/test_chat_models.py::test_response_to_result_grounding_metadata[raw_response0-expected_grounding_metadata0] - AssertionError: assert {&#x27;google_maps...s&#x27;: None, ...} == {&#x27;google_maps...a&#x27;...
=========== 1 failed, 248 passed, 2 deselected, 2 warnings in 5.43s ============</pre>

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
/nix/var/nix/b/1jajc1bpz167jj8p480ia88dv6/source/libs/partners/huggingface/dist /nix/var/nix/b/1jajc1bpz167jj8p480ia88dv6/source/libs/partners/huggingface
Unpacking to: unpacked/langchain_huggingface-1.2.0...OK
Repacking wheel as ./langchain_huggingface-1.2.0-py3-none-any.whl...OK
/nix/var/nix/b/1jajc1bpz167jj8p480ia88dv6/source/libs/partners/huggingface
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_huggingface-1.2.0-py3-none-any.whl
  - huggingface-hub&lt;1.0.0,&gt;=0.33.4 not satisfied by version 1.4.1</pre>

seagoat
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built seagoat-1.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/0yslcdsbkw9np38bhmh3pqgq41/source/dist /nix/var/nix/b/0yslcdsbkw9np38bhmh3pqgq41/source
Unpacking to: unpacked/seagoat-1.1.0...OK
Repacking wheel as ./seagoat-1.1.0-py3-none-any.whl...OK
/nix/var/nix/b/0yslcdsbkw9np38bhmh3pqgq41/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for seagoat-1.1.0-py3-none-any.whl
  - stop-words&lt;2019.0.0,&gt;=2018.7.23 not satisfied by version 2025.11.4</pre>
