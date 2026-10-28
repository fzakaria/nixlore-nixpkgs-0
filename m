From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mcp: 2.2.0 -> 2.3.0
Date: Wed, 28 Oct 2026 10:09:22 +0000
Message-ID: <578499.c6466208053@nixpkgs.nixlore.dev>
In-Reply-To: <578499@nixpkgs.nixlore.dev>
References: <578499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578499#issuecomment-6466208053
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578499`
Commit: `618406f0ce083d4e775417d6a0d373cb6dc9c445`

---
### `x86_64-linux`

  ❌ 14 packages failed to build:

- cai
- python313Packages.openai-agents
- python314Packages.openai-agents
- python313Packages.semgrep
- python313Packages.libsast
- semgrep
- python314Packages.libsast
- route-detect
- python314Packages.semgrep
- python314Packages.whispers
- swaggerhole
- python313Packages.whispers
- whispers
- mobsf

  ✅ 53 packages built:

- mcp-server-git
- mcp-server-fetch
- agentsploit
- mcp-server-time
- minimax-coding-plan-mcp
- mcp-server-memory
- minimax-mcp
- lean-lsp-mcp
- mcp-reva
- pqc-scanner
- mcp-server-sequential-thinking
- mcp-server-filesystem
- pentestgpt
- python313Packages.claude-agent-sdk
- python313Packages.bacpypes3
- litellm
- python313Packages.mcp
- python313Packages.mcp-types
- python313Packages.llm-sandbox
- markitdown-mcp
- docling-serve
- python313Packages.mistralai
- python313Packages.mcpadapt
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.pqc-audit
- newelle
- python313Packages.reptor
- python313Packages.pywiim
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.claude-agent-sdk
- python314Packages.docling-mcp
- python314Packages.bacpypes3
- python314Packages.docling-serve
- python314Packages.dspy
- python314Packages.llm-sandbox
- python314Packages.mcp
- python314Packages.mcp-types
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pqc-audit
- python314Packages.pywiim
- python314Packages.reptor
- reptor
- python313Packages.dspy
- user-scanner
- glitchtip
- python313Packages.outlines
- python313Packages.vllm
- python313Packages.torchrl
- python313Packages.kserve
- vllm

---
### `aarch64-linux`

  ❌ 16 packages failed to build:

- python313Packages.openai-agents
- python314Packages.openai-agents
- python314Packages.semgrep
- python314Packages.whispers
- swaggerhole
- whispers
- semgrep
- python314Packages.libsast
- route-detect
- python313Packages.whispers
- python313Packages.semgrep
- python313Packages.libsast
- cai
- markitdown-mcp
- newelle
- mobsf

  ✅ 47 packages built:

- mcp-server-sequential-thinking
- mcp-server-filesystem
- mcp-server-memory
- lean-lsp-mcp
- minimax-coding-plan-mcp
- mcp-server-git
- pqc-scanner
- mcp-server-fetch
- python313Packages.mcp-types
- mcp-server-time
- mcp-reva
- python313Packages.mcp
- python313Packages.mcpadapt
- minimax-mcp
- python313Packages.claude-agent-sdk
- python313Packages.pqc-audit
- python313Packages.bacpypes3
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.pywiim
- pentestgpt
- python314Packages.claude-agent-sdk
- agentsploit
- python313Packages.reptor
- python314Packages.bacpypes3
- python313Packages.llm-sandbox
- python314Packages.mcp
- python314Packages.mcp-types
- python314Packages.mcpadapt
- python314Packages.llm-sandbox
- python313Packages.dspy
- python314Packages.dspy
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pywiim
- python314Packages.pqc-audit
- user-scanner
- python314Packages.reptor
- python314Packages.mistralai
- python313Packages.mistralai
- reptor
- litellm
- glitchtip
- python314Packages.docling-mcp
- python314Packages.docling-serve
- docling-serve
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.outlines

---
### `aarch64-darwin`

  ❌ 14 packages failed to build:

- python314Packages.openai-agents
- python313Packages.openai-agents
- whispers
- python314Packages.semgrep
- semgrep
- route-detect
- python314Packages.whispers
- swaggerhole
- python314Packages.libsast
- python313Packages.semgrep
- python313Packages.libsast
- python313Packages.whispers
- python314Packages.docling-mcp
- cai

  ✅ 41 packages built:

- python313Packages.mcp-types
- mcp-server-filesystem
- python313Packages.mcp
- python313Packages.mcpadapt
- mcp-server-memory
- mcp-server-sequential-thinking
- python313Packages.llm-sandbox
- python313Packages.claude-agent-sdk
- python313Packages.bacpypes3
- python313Packages.pqc-audit
- mcp-server-git
- mcp-server-time
- pqc-scanner
- minimax-coding-plan-mcp
- mcp-reva
- python314Packages.mcp
- python314Packages.mcp-types
- python314Packages.mcpadapt
- python314Packages.bacpypes3
- lean-lsp-mcp
- python314Packages.claude-agent-sdk
- python314Packages.pqc-audit
- mcp-server-fetch
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.llm-sandbox
- minimax-mcp
- agentsploit
- python314Packages.dspy
- reptor
- python314Packages.reptor
- pentestgpt
- python313Packages.reptor
- python314Packages.mistralai
- python313Packages.mistralai
- python313Packages.dspy
- user-scanner
- litellm
- python313Packages.outlines
- python313Packages.docling-mcp
- markitdown-mcp

---

cai
<pre>
tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:2259: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._handle_events&#x27; was never awaited
    def __init__(self, name, parent):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:2259: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._stream_audio&#x27; was never awaited
    def __init__(self, name, parent):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mcp/test_mcp_util.py::test_get_all_function_tools - AttributeError: &#x27;Tool&#x27; object has no attribute &#x27;inputSchema&#x27;. Did you mean:...
================== 1 failed, 723 passed, 7 warnings in 10.30s ==================

Total CAI Session Cost: $0.000000</pre>

python313Packages.openai-agents
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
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
Successfully built openai_agents-0.22.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openai_agents-0.22.0-py3-none-any.whl
  - openai&lt;4,&gt;=3.0.0 not satisfied by version 2.53.0
  - websockets not installed</pre>

---

python313Packages.openai-agents
<pre>source root is openai_agents-0.22.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;openai_agents-0.22.0/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built openai_agents-0.22.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openai_agents-0.22.0-py3-none-any.whl
  - openai&lt;4,&gt;=3.0.0 not satisfied by version 2.53.0
  - websockets not installed</pre>

cai
<pre>
tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/lib/python3.14/unittest/mock.py:806: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._handle_events&#x27; was never awaited
    def __setattr__(self, name, value):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/lib/python3.14/unittest/mock.py:806: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._stream_audio&#x27; was never awaited
    def __setattr__(self, name, value):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mcp/test_mcp_util.py::test_get_all_function_tools - AttributeError: &#x27;Tool&#x27; object has no attribute &#x27;inputSchema&#x27;. Did you mean:...
================== 1 failed, 723 passed, 7 warnings in 14.13s ==================

Total CAI Session Cost: $0.000000</pre>

---

Error logs: `aarch64-darwin`

python314Packages.openai-agents
<pre>source root is openai_agents-0.22.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;openai_agents-0.22.0/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built openai_agents-0.22.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openai_agents-0.22.0-py3-none-any.whl
  - openai&lt;4,&gt;=3.0.0 not satisfied by version 2.53.0
  - websockets not installed</pre>

python314Packages.semgrep
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/default/e2e --ignore-glob=tests/default/e2e-other --ignore-glob=tests/default/e2e-pysemgrep --ignore-glob=tests/default/mcp -k not\ \(clean_project_url\)\ and\ not\ \(test_debug_performance\)\ and\ not\ \(test_parse_exclude_rules_auto\)\ and\ not\ \(test_send\)\ and\ not\ \(TestConfigLoaderForProducts\)\ and\ not\ \(test_install_command_download_error_records_download_reason\)\ and\ not\ \(test_install_command_metrics_off\)\ and\ not\ \(test_install_command_sends_failure_metrics\)\ and\ not\ \(test_install_command_sends_metrics_when_logged_in\)\ and\ not\ \(test_run_install_success_records_outcome\)\ and\ not\ \(test_run_install_version_check_failure_records_error\)
ImportError while loading conftest &#x27;/nix/var/nix/builds/nix-83874-322054971/source/cli/tests/conftest.py&#x27;.
tests/conftest.py:64: in &lt;module&gt;
    from semgrep.cli import cli
/nix/store/7x4g90dh2nd16ckp6wmfnivjyb753zck-python3.14-semgrep-1.180.0/lib/python3.14/site-packages/semgrep/cli.py:25: in &lt;module&gt;
    from semgrep.commands.mcp import semgrep_mcp
/nix/store/7x4g90dh2nd16ckp6wmfnivjyb753zck-python3.14-semgrep-1.180.0/lib/python3.14/site-packages/semgrep/commands/mcp.py:19: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/5mzny5xycxsc2351m80r0c9p4dcay49g-python3.14-mcp-2.3.0/lib/python3.14/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.</pre>

semgrep
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/default/e2e --ignore-glob=tests/default/e2e-other --ignore-glob=tests/default/e2e-pysemgrep --ignore-glob=tests/default/mcp -k not\ \(clean_project_url\)\ and\ not\ \(test_debug_performance\)\ and\ not\ \(test_parse_exclude_rules_auto\)\ and\ not\ \(test_send\)\ and\ not\ \(TestConfigLoaderForProducts\)\ and\ not\ \(test_install_command_download_error_records_download_reason\)\ and\ not\ \(test_install_command_metrics_off\)\ and\ not\ \(test_install_command_sends_failure_metrics\)\ and\ not\ \(test_install_command_sends_metrics_when_logged_in\)\ and\ not\ \(test_run_install_success_records_outcome\)\ and\ not\ \(test_run_install_version_check_failure_records_error\)
ImportError while loading conftest &#x27;/nix/var/nix/builds/nix-84258-717705720/source/cli/tests/conftest.py&#x27;.
tests/conftest.py:64: in &lt;module&gt;
    from semgrep.cli import cli
/nix/store/m86106jqavxpyf7xqb1dwz97h493r2c5-python3.14-semgrep-1.180.0/lib/python3.14/site-packages/semgrep/cli.py:25: in &lt;module&gt;
    from semgrep.commands.mcp import semgrep_mcp
/nix/store/m86106jqavxpyf7xqb1dwz97h493r2c5-python3.14-semgrep-1.180.0/lib/python3.14/site-packages/semgrep/commands/mcp.py:19: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/5mzny5xycxsc2351m80r0c9p4dcay49g-python3.14-mcp-2.3.0/lib/python3.14/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.</pre>

python313Packages.semgrep
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/default/e2e --ignore-glob=tests/default/e2e-other --ignore-glob=tests/default/e2e-pysemgrep --ignore-glob=tests/default/mcp -k not\ \(clean_project_url\)\ and\ not\ \(test_debug_performance\)\ and\ not\ \(test_parse_exclude_rules_auto\)\ and\ not\ \(test_send\)\ and\ not\ \(TestConfigLoaderForProducts\)\ and\ not\ \(test_install_command_download_error_records_download_reason\)\ and\ not\ \(test_install_command_metrics_off\)\ and\ not\ \(test_install_command_sends_failure_metrics\)\ and\ not\ \(test_install_command_sends_metrics_when_logged_in\)\ and\ not\ \(test_run_install_success_records_outcome\)\ and\ not\ \(test_run_install_version_check_failure_records_error\)
ImportError while loading conftest &#x27;/nix/var/nix/builds/nix-80903-2765532585/source/cli/tests/conftest.py&#x27;.
tests/conftest.py:64: in &lt;module&gt;
    from semgrep.cli import cli
/nix/store/qpf42n767shcch89q3vija764m8fxx5b-python3.13-semgrep-1.180.0/lib/python3.13/site-packages/semgrep/cli.py:25: in &lt;module&gt;
    from semgrep.commands.mcp import semgrep_mcp
/nix/store/qpf42n767shcch89q3vija764m8fxx5b-python3.13-semgrep-1.180.0/lib/python3.13/site-packages/semgrep/commands/mcp.py:19: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/hic6rgszy03zmcpg6kzhcjpn39mgklb7-python3.13-mcp-2.3.0/lib/python3.13/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.</pre>

python314Packages.docling-mcp
<pre>PASSED tests/test_remote_converter.py::TestRemoteDocumentConverter::test_picture_description_options_forwarded
PASSED tests/test_remote_converter.py::TestRemoteDocumentConverter::test_is_available_healthy
PASSED tests/test_remote_converter.py::TestRemoteDocumentConverter::test_is_available_unhealthy
PASSED tests/test_remote_sources.py::test_local_paths_pass_through
PASSED tests/test_remote_sources.py::test_http_urls_pass_through
PASSED tests/test_remote_sources.py::test_object_uri_fetched_to_temp_file
PASSED tests/test_remote_sources.py::test_fetch_failure_removes_temp_file
PASSED tests/test_remote_sources.py::test_missing_provider_package_raises_install_hint
PASSED tests/test_remote_sources.py::test_missing_provider_package_raises_install_hint_for_stream
PASSED tests/test_remote_sources.py::test_missing_fsspec_raises_install_hint
PASSED tests/test_remote_sources.py::test_supported_uri_schemes_is_sorted_and_complete
PASSED tests/test_remote_sources.py::test_local_and_http_sources_pass_through_stream
PASSED tests/test_remote_sources.py::test_object_uri_fetched_into_document_stream
PASSED tests/test_remote_sources.py::test_remote_converter_fetches_object_uri
PASSED tests/test_remote_sources.py::test_remote_cache_hit_does_not_fetch
PASSED tests/test_remote_sources.py::test_local_cache_hit_does_not_fetch
======================= 76 passed, 64 warnings in 6.18s ========================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>

cai
<pre>
tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/lib/python3.14/unittest/mock.py:2259: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._handle_events&#x27; was never awaited
    def __init__(self, name, parent):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/lib/python3.14/unittest/mock.py:2259: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._stream_audio&#x27; was never awaited
    def __init__(self, name, parent):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mcp/test_mcp_util.py::test_get_all_function_tools - AttributeError: &#x27;Tool&#x27; object has no attribute &#x27;inputSchema&#x27;. Did you mean:...
================== 1 failed, 723 passed, 7 warnings in 9.63s ===================

Total CAI Session Cost: $0.000000</pre>
