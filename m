From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mcp: 2.2.0 -> 2.3.0
Date: Tue, 27 Oct 2026 09:33:09 +0000
Message-ID: <578499.c6438373744@nixpkgs.nixlore.dev>
In-Reply-To: <578499@nixpkgs.nixlore.dev>
References: <578499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578499#issuecomment-6438373744
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578499`
Commit: `a0fa8c834a021e302d4be8952cf4a907b04c4100`

---
### `x86_64-linux`

  ❌ 16 packages failed to build:

- mcp-server-git
- newelle
- python313Packages.openai-agents
- python314Packages.openai-agents
- cai
- python314Packages.semgrep
- semgrep
- route-detect
- python314Packages.whispers
- whispers
- python314Packages.libsast
- swaggerhole
- python313Packages.semgrep
- python313Packages.libsast
- python313Packages.whispers
- mobsf

  ✅ 51 packages built:

- mcp-server-sequential-thinking
- markitdown-mcp
- pqc-scanner
- mcp-server-time
- mcp-server-memory
- mcp-server-fetch
- lean-lsp-mcp
- minimax-coding-plan-mcp
- mcp-server-filesystem
- mcp-reva
- python313Packages.claude-agent-sdk
- python313Packages.mcp-types
- minimax-mcp
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.docling-mcp
- python313Packages.llm-sandbox
- python313Packages.pqc-audit
- python313Packages.bacpypes3
- python313Packages.mistralai
- python313Packages.openinference-instrumentation-claude-agent-sdk
- agentsploit
- python313Packages.outlines
- python313Packages.dspy
- python314Packages.claude-agent-sdk
- python314Packages.docling-mcp
- pentestgpt
- python314Packages.bacpypes3
- python313Packages.reptor
- python313Packages.vllm
- python314Packages.mcp
- python314Packages.mcp-types
- python314Packages.mcpadapt
- python313Packages.torchrl
- python314Packages.llm-sandbox
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pqc-audit
- python314Packages.reptor
- python314Packages.mistralai
- python313Packages.pywiim
- python314Packages.pywiim
- reptor
- python314Packages.dspy
- python314Packages.docling-serve
- user-scanner
- vllm
- docling-serve
- litellm
- python313Packages.kserve
- python313Packages.docling-serve
- glitchtip

---
### `aarch64-linux`

  ❌ 17 packages failed to build:

- mcp-server-git
- markitdown-mcp
- newelle
- python313Packages.openai-agents
- python314Packages.openai-agents
- python313Packages.semgrep
- python313Packages.whispers
- python313Packages.libsast
- cai
- python314Packages.semgrep
- python314Packages.libsast
- semgrep
- swaggerhole
- route-detect
- whispers
- python314Packages.whispers
- mobsf

  ✅ 46 packages built:

- lean-lsp-mcp
- agentsploit
- minimax-coding-plan-mcp
- minimax-mcp
- mcp-server-time
- pqc-scanner
- pentestgpt
- mcp-server-fetch
- python313Packages.mcp-types
- mcp-reva
- mcp-server-sequential-thinking
- mcp-server-memory
- mcp-server-filesystem
- python313Packages.mcp
- python313Packages.claude-agent-sdk
- python313Packages.pqc-audit
- python313Packages.llm-sandbox
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.claude-agent-sdk
- python313Packages.dspy
- python313Packages.mistralai
- python313Packages.mcpadapt
- python314Packages.docling-mcp
- python314Packages.mcp
- python314Packages.mcp-types
- python313Packages.docling-mcp
- python314Packages.llm-sandbox
- python314Packages.mistralai
- python314Packages.pqc-audit
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.bacpypes3
- python314Packages.dspy
- python314Packages.docling-serve
- python314Packages.pywiim
- python314Packages.reptor
- python314Packages.mcpadapt
- litellm
- python313Packages.reptor
- user-scanner
- docling-serve
- reptor
- python313Packages.docling-serve
- python313Packages.pywiim
- python314Packages.bacpypes3
- glitchtip
- python313Packages.outlines

---
### `aarch64-darwin`

  ❌ 14 packages failed to build:

- mcp-server-git
- python313Packages.openai-agents
- python314Packages.openai-agents
- python314Packages.semgrep
- python314Packages.libsast
- python313Packages.semgrep
- python313Packages.libsast
- python314Packages.whispers
- swaggerhole
- whispers
- semgrep
- route-detect
- python313Packages.whispers
- cai

  ✅ 41 packages built:

- python313Packages.mcp-types
- minimax-mcp
- mcp-reva
- pentestgpt
- mcp-server-time
- lean-lsp-mcp
- pqc-scanner
- python314Packages.bacpypes3
- python314Packages.claude-agent-sdk
- python313Packages.mcp
- python313Packages.claude-agent-sdk
- python313Packages.bacpypes3
- agentsploit
- python314Packages.mcp
- python314Packages.mcp-types
- python313Packages.pqc-audit
- python314Packages.docling-mcp
- python313Packages.mcpadapt
- minimax-coding-plan-mcp
- python314Packages.pqc-audit
- python314Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.docling-mcp
- python313Packages.llm-sandbox
- mcp-server-fetch
- python314Packages.mistralai
- python314Packages.dspy
- user-scanner
- python314Packages.llm-sandbox
- python313Packages.dspy
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.openinference-instrumentation-claude-agent-sdk
- reptor
- python314Packages.reptor
- python313Packages.reptor
- litellm
- markitdown-mcp
- python313Packages.outlines
- mcp-server-memory
- mcp-server-sequential-thinking
- mcp-server-filesystem

---

Error logs: `x86_64-linux`

mcp-server-git
<pre>................                                                         [100%]

=================================== FAILURES ===================================
__________________ test_git_add_nonexistent_file_is_git_error __________________

repo = &lt;git.repo.base.Repo &#x27;/build/pytest-of-nixbld/pytest-0/test_git_add_nonexistent_file_0/repo/.git&#x27;&gt;

    async def test_git_add_nonexistent_file_is_git_error(repo: git.Repo):
        result = await call(
            None, &quot;git_add&quot;, {&quot;repo_path&quot;: str(root_of(repo)), &quot;files&quot;: [&quot;nope.txt&quot;]}
        )
        assert result[&quot;isError&quot;] is True
        text = result[&quot;content&quot;][0][&quot;text&quot;]
&gt;       assert &quot;cmdline: git add -- nope.txt&quot; in text
E       assert &#x27;cmdline: git add -- nope.txt&#x27; in &quot;Error executing tool git_add: Cmd(&#x27;/nix/store/2wlays4ahsvdx02v84s3x91ri2623qbl-git-minimal-2.56.0/bin/git&#x27;) failed du...91ri2623qbl-git-minimal-2.56.0/bin/git add -- nope.txt\n  stderr: &#x27;fatal: pathspec &#x27;nope.txt&#x27; did not match any files&#x27;&quot;

tests/test_protocol.py:441: AssertionError
=========================== short test summary info ============================
FAILED tests/test_protocol.py::test_git_add_nonexistent_file_is_git_error - assert &#x27;cmdline: git add -- nope.txt&#x27; in &quot;Error executing tool git_add: Cmd...
================= 1 failed, 184 passed, 1 deselected in 5.69s ==================</pre>

newelle
<pre>Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/nbcq9k3dahniq81zxyyr7vj1ksvcdpg2-newelle-1.5.0/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/nbcq9k3dahniq81zxyyr7vj1ksvcdpg2-newelle-1.5.0
checking for references to /build/ in /nix/store/nbcq9k3dahniq81zxyyr7vj1ksvcdpg2-newelle-1.5.0...
patching script interpreter paths in /nix/store/nbcq9k3dahniq81zxyyr7vj1ksvcdpg2-newelle-1.5.0
stripping (with command strip and flags -S -p) in /nix/store/nbcq9k3dahniq81zxyyr7vj1ksvcdpg2-newelle-1.5.0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/nbcq9k3dahniq81zxyyr7vj1ksvcdpg2-newelle-1.5.0/bin/newelle&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/igq021mih1grnxs4ipd2d6v8ivg27sr1-lsb_release/bin:/nix/store/kwyi4bq5s2qgwbhz6cs4gjy57c2zdxws-bash-interactive-5.3p20/bin:/nix/store/8280gf6l76z9gqb1hwk3c29ivskspjl2-ffmpeg-9.0.2-bin/bin</pre>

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
================== 1 failed, 723 passed, 7 warnings in 9.19s ===================

Total CAI Session Cost: $0.000000</pre>

---

Error logs: `aarch64-linux`

mcp-server-git
<pre>................                                                         [100%]

=================================== FAILURES ===================================
__________________ test_git_add_nonexistent_file_is_git_error __________________

repo = &lt;git.repo.base.Repo &#x27;/build/pytest-of-nixbld/pytest-0/test_git_add_nonexistent_file_0/repo/.git&#x27;&gt;

    async def test_git_add_nonexistent_file_is_git_error(repo: git.Repo):
        result = await call(
            None, &quot;git_add&quot;, {&quot;repo_path&quot;: str(root_of(repo)), &quot;files&quot;: [&quot;nope.txt&quot;]}
        )
        assert result[&quot;isError&quot;] is True
        text = result[&quot;content&quot;][0][&quot;text&quot;]
&gt;       assert &quot;cmdline: git add -- nope.txt&quot; in text
E       assert &#x27;cmdline: git add -- nope.txt&#x27; in &quot;Error executing tool git_add: Cmd(&#x27;/nix/store/8gw3yn37j5cw4zx6z5kvb92akcbapw14-git-minimal-2.56.0/bin/git&#x27;) failed du...92akcbapw14-git-minimal-2.56.0/bin/git add -- nope.txt\n  stderr: &#x27;fatal: pathspec &#x27;nope.txt&#x27; did not match any files&#x27;&quot;

tests/test_protocol.py:441: AssertionError
=========================== short test summary info ============================
FAILED tests/test_protocol.py::test_git_add_nonexistent_file_is_git_error - assert &#x27;cmdline: git add -- nope.txt&#x27; in &quot;Error executing tool git_add: Cmd...
================= 1 failed, 184 passed, 1 deselected in 9.51s ==================</pre>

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
================== 1 failed, 723 passed, 7 warnings in 13.74s ==================

Total CAI Session Cost: $0.000000</pre>

---

Error logs: `aarch64-darwin`

mcp-server-git
<pre>................                                                         [100%]

=================================== FAILURES ===================================
__________________ test_git_add_nonexistent_file_is_git_error __________________

repo = &lt;git.repo.base.Repo &#x27;/nix/var/nix/builds/nix-49194-219576138/pytest-of-_nixbld13/pytest-0/test_git_add_nonexistent_file_0/repo/.git&#x27;&gt;

    async def test_git_add_nonexistent_file_is_git_error(repo: git.Repo):
        result = await call(
            None, &quot;git_add&quot;, {&quot;repo_path&quot;: str(root_of(repo)), &quot;files&quot;: [&quot;nope.txt&quot;]}
        )
        assert result[&quot;isError&quot;] is True
        text = result[&quot;content&quot;][0][&quot;text&quot;]
&gt;       assert &quot;cmdline: git add -- nope.txt&quot; in text
E       assert &#x27;cmdline: git add -- nope.txt&#x27; in &quot;Error executing tool git_add: Cmd(&#x27;/nix/store/cd4lgys7vw1kzl00z9sr5cvqldcxp9kh-git-minimal-2.56.0/bin/git&#x27;) failed du...cvqldcxp9kh-git-minimal-2.56.0/bin/git add -- nope.txt\n  stderr: &#x27;fatal: pathspec &#x27;nope.txt&#x27; did not match any files&#x27;&quot;

tests/test_protocol.py:441: AssertionError
=========================== short test summary info ============================
FAILED tests/test_protocol.py::test_git_add_nonexistent_file_is_git_error - assert &#x27;cmdline: git add -- nope.txt&#x27; in &quot;Error executing tool git_add: Cmd...
================= 1 failed, 184 passed, 1 deselected in 40.59s =================</pre>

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
ImportError while loading conftest &#x27;/nix/var/nix/builds/nix-45780-724883532/source/cli/tests/conftest.py&#x27;.
tests/conftest.py:64: in &lt;module&gt;
    from semgrep.cli import cli
/nix/store/7x4g90dh2nd16ckp6wmfnivjyb753zck-python3.14-semgrep-1.180.0/lib/python3.14/site-packages/semgrep/cli.py:25: in &lt;module&gt;
    from semgrep.commands.mcp import semgrep_mcp
/nix/store/7x4g90dh2nd16ckp6wmfnivjyb753zck-python3.14-semgrep-1.180.0/lib/python3.14/site-packages/semgrep/commands/mcp.py:19: in &lt;module&gt;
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
ImportError while loading conftest &#x27;/nix/var/nix/builds/nix-31511-2578375456/source/cli/tests/conftest.py&#x27;.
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
ImportError while loading conftest &#x27;/nix/var/nix/builds/nix-46571-4006579985/source/cli/tests/conftest.py&#x27;.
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
================== 1 failed, 723 passed, 7 warnings in 14.95s ==================

Total CAI Session Cost: $0.000000</pre>
