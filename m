From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mcp: 2.2.0 -> 2.3.0
Date: Tue, 27 Oct 2026 10:34:29 +0000
Message-ID: <578499.c6439669978@nixpkgs.nixlore.dev>
In-Reply-To: <578499@nixpkgs.nixlore.dev>
References: <578499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578499#issuecomment-6439669978
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578499`
Commit: `3df2bc90805766bf511645286dae041e92f75864`

---
### `x86_64-linux`

  ❌ 15 packages failed to build:

- cai
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- semgrep
- swaggerhole
- python314Packages.openai-agents
- python313Packages.semgrep
- python314Packages.libsast
- whispers
- python313Packages.openai-agents
- python313Packages.libsast
- mobsf
- python313Packages.whispers
- newelle

  ✅ 52 packages built:

- agentsploit
- mcp-server-time
- minimax-coding-plan-mcp
- minimax-mcp
- lean-lsp-mcp
- mcp-server-filesystem
- mcp-server-fetch
- mcp-reva
- mcp-server-memory
- python313Packages.mcp-types
- mcp-server-git
- python313Packages.llm-sandbox
- python313Packages.pywiim
- python313Packages.mcp
- mcp-server-sequential-thinking
- python313Packages.reptor
- glitchtip
- docling-serve
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python313Packages.pqc-audit
- python314Packages.claude-agent-sdk
- pentestgpt
- python314Packages.mcp
- python314Packages.mcp-types
- python314Packages.llm-sandbox
- python314Packages.mcpadapt
- python314Packages.dspy
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pqc-audit
- python314Packages.pywiim
- python314Packages.reptor
- python314Packages.mistralai
- user-scanner
- pqc-scanner
- reptor
- python314Packages.bacpypes3
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.outlines
- python313Packages.claude-agent-sdk
- python313Packages.docling-mcp
- python313Packages.mcpadapt
- python313Packages.dspy
- python313Packages.bacpypes3
- litellm
- python313Packages.mistralai
- markitdown-mcp
- vllm
- python313Packages.docling-serve
- python313Packages.torchrl
- python313Packages.kserve
- python313Packages.vllm

---
### `aarch64-linux`

  ❌ 16 packages failed to build:

- python313Packages.openai-agents
- python314Packages.openai-agents
- python313Packages.libsast
- swaggerhole
- whispers
- semgrep
- route-detect
- markitdown-mcp
- newelle
- python314Packages.whispers
- cai
- python313Packages.semgrep
- mobsf
- python313Packages.whispers
- python314Packages.libsast
- python314Packages.semgrep

  ✅ 47 packages built:

- agentsploit
- mcp-server-fetch
- mcp-reva
- lean-lsp-mcp
- mcp-server-time
- python313Packages.mcp-types
- minimax-coding-plan-mcp
- mcp-server-git
- minimax-mcp
- python313Packages.mcp
- python313Packages.pqc-audit
- python313Packages.pywiim
- python313Packages.llm-sandbox
- python313Packages.mcpadapt
- python313Packages.reptor
- python314Packages.claude-agent-sdk
- pqc-scanner
- pentestgpt
- python313Packages.claude-agent-sdk
- python314Packages.dspy
- python314Packages.llm-sandbox
- python314Packages.mcp
- python314Packages.mcp-types
- python314Packages.mcpadapt
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pqc-audit
- python314Packages.pywiim
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.reptor
- mcp-server-memory
- mcp-server-filesystem
- python313Packages.dspy
- user-scanner
- reptor
- mcp-server-sequential-thinking
- litellm
- python313Packages.docling-serve
- python314Packages.mistralai
- docling-serve
- python313Packages.mistralai
- glitchtip
- python313Packages.bacpypes3
- python314Packages.docling-serve
- python314Packages.bacpypes3
- python313Packages.outlines
- python314Packages.docling-mcp
- python313Packages.docling-mcp

---
### `aarch64-darwin`

  ❌ 13 packages failed to build:

- python313Packages.openai-agents
- python313Packages.semgrep
- python313Packages.whispers
- python314Packages.openai-agents
- semgrep
- route-detect
- swaggerhole
- whispers
- cai
- python314Packages.libsast
- python314Packages.semgrep
- python313Packages.libsast
- python314Packages.whispers

  ✅ 42 packages built:

- agentsploit
- python313Packages.mcp-types
- mcp-server-fetch
- python313Packages.outlines
- python313Packages.reptor
- python314Packages.bacpypes3
- python314Packages.claude-agent-sdk
- lean-lsp-mcp
- python313Packages.claude-agent-sdk
- mcp-server-memory
- pqc-scanner
- python314Packages.mcp
- minimax-coding-plan-mcp
- python314Packages.mcp-types
- python314Packages.mcpadapt
- pentestgpt
- mcp-server-time
- python314Packages.pqc-audit
- python313Packages.mcpadapt
- mcp-server-sequential-thinking
- python314Packages.dspy
- reptor
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.docling-mcp
- python314Packages.mistralai
- user-scanner
- python313Packages.mistralai
- litellm
- python313Packages.pqc-audit
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.reptor
- minimax-mcp
- python313Packages.llm-sandbox
- python313Packages.dspy
- python314Packages.llm-sandbox
- mcp-server-git
- mcp-reva
- python313Packages.bacpypes3
- python313Packages.mcp
- markitdown-mcp
- mcp-server-filesystem
- python313Packages.docling-mcp

---

Error logs: `x86_64-linux`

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
================== 1 failed, 723 passed, 7 warnings in 9.56s ===================

Total CAI Session Cost: $0.000000</pre>

python314Packages.openai-agents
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

newelle
<pre>Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/3rz9dipj0iqsaxam2y92pdybs7vax8gv-newelle-1.5.0/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/3rz9dipj0iqsaxam2y92pdybs7vax8gv-newelle-1.5.0
checking for references to /build/ in /nix/store/3rz9dipj0iqsaxam2y92pdybs7vax8gv-newelle-1.5.0...
patching script interpreter paths in /nix/store/3rz9dipj0iqsaxam2y92pdybs7vax8gv-newelle-1.5.0
stripping (with command strip and flags -S -p) in /nix/store/3rz9dipj0iqsaxam2y92pdybs7vax8gv-newelle-1.5.0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/3rz9dipj0iqsaxam2y92pdybs7vax8gv-newelle-1.5.0/bin/newelle&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/igq021mih1grnxs4ipd2d6v8ivg27sr1-lsb_release/bin:/nix/store/kwyi4bq5s2qgwbhz6cs4gjy57c2zdxws-bash-interactive-5.3p20/bin:/nix/store/8280gf6l76z9gqb1hwk3c29ivskspjl2-ffmpeg-9.0.2-bin/bin</pre>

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
================== 1 failed, 723 passed, 7 warnings in 14.33s ==================

Total CAI Session Cost: $0.000000</pre>

---

Error logs: `aarch64-darwin`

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
ImportError while loading conftest &#x27;/nix/var/nix/builds/nix-78047-163631542/source/cli/tests/conftest.py&#x27;.
tests/conftest.py:64: in &lt;module&gt;
    from semgrep.cli import cli
/nix/store/qpf42n767shcch89q3vija764m8fxx5b-python3.13-semgrep-1.180.0/lib/python3.13/site-packages/semgrep/cli.py:25: in &lt;module&gt;
    from semgrep.commands.mcp import semgrep_mcp
/nix/store/qpf42n767shcch89q3vija764m8fxx5b-python3.13-semgrep-1.180.0/lib/python3.13/site-packages/semgrep/commands/mcp.py:19: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/hic6rgszy03zmcpg6kzhcjpn39mgklb7-python3.13-mcp-2.3.0/lib/python3.13/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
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
ImportError while loading conftest &#x27;/nix/var/nix/builds/nix-78753-1454581745/source/cli/tests/conftest.py&#x27;.
tests/conftest.py:64: in &lt;module&gt;
    from semgrep.cli import cli
/nix/store/m86106jqavxpyf7xqb1dwz97h493r2c5-python3.14-semgrep-1.180.0/lib/python3.14/site-packages/semgrep/cli.py:25: in &lt;module&gt;
    from semgrep.commands.mcp import semgrep_mcp
/nix/store/m86106jqavxpyf7xqb1dwz97h493r2c5-python3.14-semgrep-1.180.0/lib/python3.14/site-packages/semgrep/commands/mcp.py:19: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/5mzny5xycxsc2351m80r0c9p4dcay49g-python3.14-mcp-2.3.0/lib/python3.14/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.</pre>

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
================== 1 failed, 723 passed, 7 warnings in 9.55s ===================

Total CAI Session Cost: $0.000000</pre>

python314Packages.semgrep
<pre>copying src/semgrep/commands/ci.py -&gt; build/lib/semgrep/commands
copying src/semgrep/commands/__init__.py -&gt; build/lib/semgrep/commands
copying src/semgrep/commands/mcp.py -&gt; build/lib/semgrep/commands
copying src/semgrep/commands/scan.py -&gt; build/lib/semgrep/commands
copying src/semgrep/commands/install.py -&gt; build/lib/semgrep/commands
copying src/semgrep/commands/login.py -&gt; build/lib/semgrep/commands
copying src/semgrep/commands/publish.py -&gt; build/lib/semgrep/commands
creating build/lib/semgrep/external
copying src/semgrep/external/git_url_parser.py -&gt; build/lib/semgrep/external
copying src/semgrep/external/__init__.py -&gt; build/lib/semgrep/external
copying src/semgrep/external/pymmh3.py -&gt; build/lib/semgrep/external
creating build/lib/semgrep/mcp/utilities
copying src/semgrep/mcp/utilities/tracing.py -&gt; build/lib/semgrep/mcp/utilities
copying src/semgrep/mcp/utilities/__init__.py -&gt; build/lib/semgrep/mcp/utilities
copying src/semgrep/mcp/utilities/utils.py -&gt; build/lib/semgrep/mcp/utilities
copying src/semgrep/mcp/utilities/token_verifier.py -&gt; build/lib/semgrep/mcp/utilities
creating build/lib/semgrep/mcp/hooks
copying src/semgrep/mcp/hooks/inject_secure_defaults.py -&gt; build/lib/semgrep/mcp/hooks
copying src/semgrep/mcp/hooks/post_tool.py -&gt; build/lib/semgrep/mcp/hooks
copying src/semgrep/mcp</pre>
