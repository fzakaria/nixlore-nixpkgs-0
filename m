From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anthropic: 1.6.0 -> 1.8.0
Date: Wed, 07 Oct 2026 20:24:24 +0000
Message-ID: <567682.c6046172097@nixpkgs.nixlore.dev>
In-Reply-To: <567682@nixpkgs.nixlore.dev>
References: <567682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567682#issuecomment-6046172097
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567682 --checkout commit`
Commit: `cd4fa6e4951c87c5f9021f86b1f9c3543caa0d00`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- atopile
- crewai
- python313Packages.atopile
- python313Packages.crewai
- python314Packages.crewai
- python314Packages.atopile
- tests.home-assistant-components.anthropic

  ✅ 151 packages built:

- agentsploit
- gpt-cli
- langgraph-cli
- gnome-frog
- ha-mcp
- mcp-nixos
- home-assistant-custom-components.ha_mcp_tools
- litellm
- aider-chat-with-bedrock
- mlflow-server
- pentestgpt
- aider-chat
- pdf-mcp
- aider-chat-with-playwright
- oterm
- aider-chat-with-browser
- adscan
- python313Packages.chatlas
- python313Packages.anthropic
- lasuite-drive
- lasuite-docs
- lasuite-meet
- newelle
- python313Packages.fastmcp
- python313Packages.great-tables
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- aider-chat-with-help
- python313Packages.chromadb
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-deepseek
- python313Packages.langchain-google-genai
- python313Packages.langchain-groq
- open-webui
- python313Packages.langchain-classic
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.databricks-sdk
- python313Packages.langchain-sail
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langchain-perplexity
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- aider-chat-full
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-sdk
- python313Packages.langgraph-store-mongodb
- python313Packages.langsmith
- python313Packages.langgraph-cli
- music-assistant
- python313Packages.llm-anthropic
- python313Packages.instructor
- python313Packages.mlflow-skinny
- python313Packages.ha-mcp
- python313Packages.mlflow-tracing
- python313Packages.nemo-relay
- python313Packages.langchain-fireworks
- python313Packages.ploomber-core
- python313Packages.posthog
- python313Packages.jupysql-plugin
- python313Packages.pylitterbot
- python313Packages.shiny
- python313Packages.sphinx-llm
- python313Packages.kserve
- python313Packages.vllm
- python314Packages.anthropic
- python313Packages.jupysql
- python314Packages.chatlas
- python313Packages.sagemaker-mlflow
- python313Packages.outlines
- python313Packages.mmcv
- python313Packages.langchain-mistralai
- python313Packages.daft
- python314Packages.instructor
- python314Packages.great-tables
- python314Packages.jupysql-plugin
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-chroma
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-core
- python314Packages.langchain-deepseek
- python314Packages.ha-mcp
- python313Packages.langchain-chroma
- python314Packages.fastmcp
- python314Packages.langchain-google-genai
- python313Packages.langgraph-prebuilt
- python313Packages.mmengine
- python313Packages.langchain-huggingface
- python314Packages.langchain-mistralai
- python314Packages.langchain-groq
- python314Packages.databricks-sdk
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langchain-sail
- python314Packages.langchain-perplexity
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langchain-mongodb
- python314Packages.langgraph-prebuilt
- python313Packages.llama-index-vector-stores-chroma
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-cli
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langsmith
- python314Packages.jupysql
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow-tracing
- python314Packages.langchain-ollama
- python314Packages.langgraph-sdk
- python313Packages.torchrl
- python314Packages.langchain-fireworks
- python314Packages.posthog
- python314Packages.ploomber-core
- python314Packages.llm-anthropic
- python314Packages.mlflow-skinny
- python314Packages.sphinx-llm
- python314Packages.nemo-relay
- python314Packages.langchain-openai
- python314Packages.mlflow
- tftui
- python314Packages.sagemaker-mlflow
- python314Packages.pylitterbot
- seagoat
- python314Packages.shiny
- python314Packages.chromadb
- python314Packages.daft
- python314Packages.mmcv
- python313Packages.mlflow
- python314Packages.langchain-huggingface
- python314Packages.mmengine
- vllm
- python314Packages.llama-index-vector-stores-chroma
- tests.home-assistant-components.litterrobot
- vectorcode
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/31sag17ym3bsh51dc8iq4rkkrb1cf23l-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/31sag17ym3bsh51dc8iq4rkkrb1cf23l-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/31sag17ym3bsh51dc8iq4rkkrb1cf23l-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

crewai
<pre>lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:69: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

lib/crewai/tests/utilities/test_converter.py::test_internal_instructor_does_not_double_prefix_qualified_models
  /nix/store/yz25mbc7iral3siaqkcyalkks8xi2raw-python3.14-google-genai-2.16.0/lib/python3.14/site-packages/google/genai/types.py:42: DeprecationWarning: &#x27;_UnionGenericAlias&#x27; is deprecated and slated for removal in Python 3.17
    VersionedUnionType = Union[builtin_types.UnionType, _UnionGenericAlias]

../../../../nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-g0ma7f3x&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-o2pkcac0&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_agent.py::test_litellm_auth_error_handling - vcr.errors.CannotOverwriteExistingCassetteException: Can&#x27;t overwrite existi...
========== 1 failed, 3114 passed, 28 skipped, 6554 warnings in 26.17s ==========</pre>

python313Packages.atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/xg2nx6vq47hbg8zdg434mcyfphkarfwb-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/xg2nx6vq47hbg8zdg434mcyfphkarfwb-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/xg2nx6vq47hbg8zdg434mcyfphkarfwb-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.crewai
<pre>lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_with_import_error
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:41: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some_module&quot;, purpose=&quot;testing error handling&quot;)

lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_with_attr
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:52: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    loads = require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;loads&quot;)

../../../../nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469
  /nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-zt1bx6hs&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423
  /nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-i_86r59k&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_agent.py::test_litellm_auth_error_handling - vcr.errors.CannotOverwriteExistingCassetteException: Can&#x27;t overwrite existi...
========== 1 failed, 3114 passed, 28 skipped, 3296 warnings in 26.20s ==========</pre>

python314Packages.crewai
<pre>    VersionedUnionType = Union[builtin_types.UnionType, _UnionGenericAlias]

lib/crewai/tests/tools/test_tool_failure.py::TestEndToEndPolicies::test_default_agent_warns
  /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/typing.py:433: RuntimeWarning: coroutine &#x27;AsyncTool._run&#x27; was never awaited
    def _eval_type(t, globalns, localns, type_params=_sentinel, *, recursive_guard=frozenset(),
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

../../../../nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-ii5403_t&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-mnn95oxf&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_agent.py::test_litellm_auth_error_handling - vcr.errors.CannotOverwriteExistingCassetteException: Can&#x27;t overwrite existi...
========== 1 failed, 3114 passed, 28 skipped, 6561 warnings in 26.84s ==========</pre>

tests.home-assistant-components.anthropic
<pre>FAILED tests/components/anthropic/test_conversation.py::test_history_conversion[content1] - ValueError: Agent conversation.claude_conversation not found
FAILED tests/components/anthropic/test_conversation.py::test_history_conversion[content2] - ValueError: Agent conversation.claude_conversation not found
FAILED tests/components/anthropic/test_conversation.py::test_history_conversion[content3] - ValueError: Agent conversation.claude_conversation not found
FAILED tests/components/anthropic/test_conversation.py::test_history_conversion[content4] - ValueError: Agent conversation.claude_conversation not found
FAILED tests/components/anthropic/test_conversation.py::test_history_conversion[content5] - ValueError: Agent conversation.claude_conversation not found
FAILED tests/components/anthropic/test_conversation.py::test_history_conversion[content6] - ValueError: Agent conversation.claude_conversation not found
FAILED tests/components/anthropic/test_conversation.py::test_history_conversion[content7] - ValueError: Agent conversation.claude_conversation not found
FAILED tests/components/anthropic/test_conversation.py::test_history_conversion[content8] - ValueError: Agent conversation.claude_conversation not found
FAILED tests/components/anthropic/test_conversation.py::test_history_conversion_skips_whitespace_content - ValueError: Agent conversation.claude_conversation not found
FAILED tests/components/anthropic/test_coordinator.py::test_auth_error_handling - ValueError: Agent conversation.claude_conversation not found
FAILED tests/components/anthropic/test_coordinator.py::test_connection_error_handling - assert None
FAILED tests/components/anthropic/test_coordinator.py::test_connection_check_reauth - assert None
FAILED tests/components/anthropic/test_coordinator.py::test_connection_restore - assert None
FAILED tests/components/anthropic/test_diagnostics.py::test_entry_diagnostics - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/anthropic/test_init.py::test_init_error[side_effect0-Connection error] - AssertionError: assert &#x27;Connection error&#x27; in &#x27;2026-10-07 20:02:30.238 INFO ...
FAILED tests/components/anthropic/test_init.py::test_init_error[side_effect1-Request timed out] - AssertionError: assert &#x27;Request timed out&#x27; in &#x27;2026-10-07 20:02:30.279 INFO...
FAILED tests/components/anthropic/test_init.py::test_init_error[side_effect2-Your credit balance is too low to access the Claude API] - AssertionError: assert &#x27;Your credit balance is too low to access the Claude...
FAILED tests/components/anthropic/test_init.py::test_init_auth_error - AssertionError: assert &lt;ConfigEntryState.SETUP_RETRY: &#x27;setup_retry&#x27;&gt; is &lt;Co...
FAILED tests/components/anthropic/test_init.py::test_init_repair_issue - AssertionError: assert None
======================== 98 failed, 23 passed in 6.38s =========================</pre>
