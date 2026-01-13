From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fakeredis: 2.32.0 -> 2.33.0
Date: Tue, 13 Jan 2026 13:46:25 +0000
Message-ID: <479678.c3744425197@nixpkgs.nixlore.dev>
In-Reply-To: <479678@nixpkgs.nixlore.dev>
References: <479678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479678#issuecomment-3744425197
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479678`
Commit: `beeadb7be29c108c6ee118e3570520db75bd9b57`

---
### `x86_64-linux`

  :x: 60 packages failed to build:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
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
- python314Packages.django-modelsearch
- python314Packages.django-modelsearch.dist
- python314Packages.django-tasks
- python314Packages.django-tasks.dist
- python314Packages.dockerflow
- python314Packages.dockerflow.dist
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-factories.dist
- python314Packages.wagtail-localize
- python314Packages.wagtail-localize.dist
- python314Packages.wagtail-modeladmin
- python314Packages.wagtail-modeladmin.dist
- python314Packages.wagtail.dist

  :white_check_mark: 92 packages built:

- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- pretix
- pretix.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.django-modelsearch
- python313Packages.django-modelsearch.dist
- python313Packages.django-tasks
- python313Packages.django-tasks.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.fakeredis
- python313Packages.fakeredis.dist
- python313Packages.fastapi-mail
- python313Packages.fastapi-mail.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.langgraph
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.opentelemetry-instrumentation-redis
- python313Packages.opentelemetry-instrumentation-redis.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist
- python313Packages.wagtail.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.fakeredis
- python314Packages.fakeredis.dist
- python314Packages.fastapi-mail
- python314Packages.fastapi-mail.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.langgraph.dist
- python314Packages.opentelemetry-instrumentation-redis
- python314Packages.opentelemetry-instrumentation-redis.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

langgraph-cli
<pre>  File &quot;/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: zstandard.backend_c, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md (total: 4)
/nix/store/8b277lnn98fy2y89ms2p3z44wjp59shm-pytest-check-hook/nix-support/setup-hook: line 23:   252 Segmentation fault         (core dumped) /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.langchain
<pre>
&gt;           assert &quot;truncated at 50 bytes&quot; in result.lower()
E           AssertionError: assert &#x27;truncated at 50 bytes&#x27; in &#x27;[stderr] /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash: line 1: python3: command not found\n\nexit code: 127&#x27;
E            +  where &#x27;[stderr] /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash: line 1: python3: command not found\n\nexit code: 127&#x27; = &lt;built-in method lower of str object at 0x7ffff280cea0&gt;()
E            +    where &lt;built-in method lower of str object at 0x7ffff280cea0&gt; = &#x27;[stderr] /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash: line 1: python3: command not found\n\nExit code: 127&#x27;.lower

tests/unit_tests/agents/middleware/implementations/test_shell_tool.py:328: AssertionError
--------------------------- snapshot report summary ----------------------------
22 snapshots passed.
============================= slowest 5 durations ==============================
1.00s call     tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_startup_command_failure
1.00s call     tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_shutdown_command_failure_logged
0.72s call     tests/unit_tests/agents/middleware/implementations/test_tool_retry.py::test_tool_retry_async_backoff_timing
0.71s call     tests/unit_tests/agents/middleware/implementations/test_tool_retry.py::test_tool_retry_backoff_timing
0.71s call     tests/unit_tests/agents/middleware/implementations/test_model_retry.py::test_model_retry_async_backoff_timing
=========================== short test summary info ============================
FAILED tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_truncation_by_bytes - AssertionError: assert &#x27;truncated at 50 bytes&#x27; in &#x27;[stderr] /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash: line 1: python3: command not found\n\nexit code: 127&#x27;
 +  where &#x27;[stderr] /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash: line 1: python3: command not found\n\nexit code: 127&#x27; = &lt;built-in method lower of str object at 0x7ffff280cea0&gt;()
 +    where &lt;built-in method lower of str object at 0x7ffff280cea0&gt; = &#x27;[stderr] /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash: line 1: python3: command not found\n\nExit code: 127&#x27;.lower
=========== 1 failed, 611 passed, 17 skipped, 4 deselected in 12.80s ===========</pre>
