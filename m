From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mcp: 1.25.0 -> 1.26.0
Date: Mon, 26 Jan 2026 17:00:06 +0000
Message-ID: <483941.c3800651230@nixpkgs.nixlore.dev>
In-Reply-To: <483941@nixpkgs.nixlore.dev>
References: <483941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483941#issuecomment-3800651230
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483941`
Commit: `4967d1fc87e7943ac384d613a2ad807f38b169ef`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

  :white_check_mark: 81 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- litellm
- litellm.dist
- mcp-proxy
- mcp-proxy.dist
- mistral-vibe
- mistral-vibe.dist
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- powerview
- powerview.dist
- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- semgrep (python313Packages.semgrep)
- semgrep.dist (python313Packages.semgrep.dist)
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist
- python314Packages.django-mcp-server
- python314Packages.django-mcp-server.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.mcp
- python314Packages.mcp.dist
- python314Packages.mcpadapt
- python314Packages.mcpadapt.dist
- python314Packages.openai-agents
- python314Packages.openai-agents.dist
- python314Packages.semgrep
- python314Packages.semgrep.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.whispers
- python314Packages.whispers.dist
- rembg
- rembg.dist
- route-detect
- route-detect.dist
- swaggerhole
- swaggerhole.dist
- tests.home-assistant-component-tests.mcp
- tests.home-assistant-component-tests.mcp_server
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- vllm
- vllm.dist

---
### `aarch64-linux`

  :x: 22 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- open-webui
- open-webui.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- rembg
- rembg.dist

  :white_check_mark: 54 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- litellm
- litellm.dist
- mcp-proxy
- mcp-proxy.dist
- mistral-vibe
- mistral-vibe.dist
- pentestgpt
- pentestgpt.dist
- powerview
- powerview.dist
- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- semgrep (python313Packages.semgrep)
- semgrep.dist (python313Packages.semgrep.dist)
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist
- python314Packages.django-mcp-server
- python314Packages.django-mcp-server.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
- python314Packages.mcp
- python314Packages.mcp.dist
- python314Packages.mcpadapt
- python314Packages.mcpadapt.dist
- python314Packages.openai-agents
- python314Packages.openai-agents.dist
- python314Packages.semgrep
- python314Packages.semgrep.dist
- python314Packages.whispers
- python314Packages.whispers.dist
- route-detect
- route-detect.dist
- swaggerhole
- swaggerhole.dist
- tests.home-assistant-component-tests.mcp
- tests.home-assistant-component-tests.mcp_server

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

  :white_check_mark: 59 packages built:

- litellm
- litellm.dist
- mcp-proxy
- mcp-proxy.dist
- mistral-vibe
- mistral-vibe.dist
- pentestgpt
- pentestgpt.dist
- powerview
- powerview.dist
- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- semgrep (python313Packages.semgrep)
- semgrep.dist (python313Packages.semgrep.dist)
- python313Packages.smolagents
- python313Packages.smolagents.dist
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist
- python314Packages.django-mcp-server
- python314Packages.django-mcp-server.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.mcp
- python314Packages.mcp.dist
- python314Packages.mcpadapt
- python314Packages.mcpadapt.dist
- python314Packages.openai-agents
- python314Packages.openai-agents.dist
- python314Packages.semgrep
- python314Packages.semgrep.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.whispers
- python314Packages.whispers.dist
- rembg
- rembg.dist
- route-detect
- route-detect.dist
- swaggerhole
- swaggerhole.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

python313Packages.fastmcp
<pre>tests/client/test_openapi.py:184
  /build/source/tests/client/test_openapi.py:184: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=2, delay=1)

tests/test_mcp_config.py:639
  /build/source/tests/test_mcp_config.py:639: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3)

tests/deprecated/test_exclude_args.py::test_tool_exclude_args_in_tool_manager
tests/deprecated/test_exclude_args.py::test_tool_exclude_args_without_default_value_raises_error
tests/deprecated/test_exclude_args.py::test_add_tool_method_exclude_args
tests/deprecated/test_exclude_args.py::test_tool_functionality_with_exclude_args
tests/deprecated/test_exclude_args.py::test_exclude_args_with_non_serializable_type
  /nix/store/0da7l7s2zgizl4wa8lwr2bdjnh9i2wh3-python3.13-fastmcp-2.14.3/lib/python3.13/site-packages/fastmcp/tools/tool.py:212: DeprecationWarning: The `exclude_args` parameter is deprecated as of FastMCP 2.14. Use dependency injection with `Depends()` instead for better lifecycle management. See https://gofastmcp.com/servers/dependencies for examples.
    return FunctionTool.from_function(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/server/middleware/test_tool_injection.py::TestResourceToolMiddleware::test_read_resource_tool_works - assert [TextContent(...e, meta=None)] == [TextContent(...e, meta=None)]
= 1 failed, 3147 passed, 60 deselected, 13 xfailed, 1 xpassed, 8 warnings in 128.93s (0:02:08) =</pre>

---

Error logs: `aarch64-linux`

python313Packages.fastmcp
<pre>tests/client/test_openapi.py:184
  /build/source/tests/client/test_openapi.py:184: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=2, delay=1)

tests/test_mcp_config.py:639
  /build/source/tests/test_mcp_config.py:639: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3)

tests/deprecated/test_exclude_args.py::test_tool_exclude_args_in_tool_manager
tests/deprecated/test_exclude_args.py::test_tool_exclude_args_without_default_value_raises_error
tests/deprecated/test_exclude_args.py::test_add_tool_method_exclude_args
tests/deprecated/test_exclude_args.py::test_tool_functionality_with_exclude_args
tests/deprecated/test_exclude_args.py::test_exclude_args_with_non_serializable_type
  /nix/store/dxx1zilwnkrn11wjqpirjjvbn6x1rqfd-python3.13-fastmcp-2.14.3/lib/python3.13/site-packages/fastmcp/tools/tool.py:212: DeprecationWarning: The `exclude_args` parameter is deprecated as of FastMCP 2.14. Use dependency injection with `Depends()` instead for better lifecycle management. See https://gofastmcp.com/servers/dependencies for examples.
    return FunctionTool.from_function(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/server/middleware/test_tool_injection.py::TestResourceToolMiddleware::test_read_resource_tool_works - assert [TextContent(...e, meta=None)] == [TextContent(...e, meta=None)]
= 1 failed, 3147 passed, 60 deselected, 13 xfailed, 1 xpassed, 8 warnings in 130.38s (0:02:10) =</pre>

python313Packages.gradio
<pre>  File &quot;/nix/store/xlx943p9l775fqpzbrh2k8acyjw8s8gs-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 979 in genitems
  File &quot;/nix/store/xlx943p9l775fqpzbrh2k8acyjw8s8gs-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 813 in perform_collect
  File &quot;/nix/store/xlx943p9l775fqpzbrh2k8acyjw8s8gs-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 353 in pytest_collection
  File &quot;/nix/store/xgimb84wlfjzrh60jdq33pvqmdfx8i4m-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/xgimb84wlfjzrh60jdq33pvqmdfx8i4m-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/xgimb84wlfjzrh60jdq33pvqmdfx8i4m-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/xlx943p9l775fqpzbrh2k8acyjw8s8gs-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 342 in _main
  File &quot;/nix/store/xlx943p9l775fqpzbrh2k8acyjw8s8gs-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/xlx943p9l775fqpzbrh2k8acyjw8s8gs-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/xgimb84wlfjzrh60jdq33pvqmdfx8i4m-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/xgimb84wlfjzrh60jdq33pvqmdfx8i4m-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/xgimb84wlfjzrh60jdq33pvqmdfx8i4m-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/xlx943p9l775fqpzbrh2k8acyjw8s8gs-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/xlx943p9l775fqpzbrh2k8acyjw8s8gs-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/xlx943p9l775fqpzbrh2k8acyjw8s8gs-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, yaml._yaml, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, audioop._audioop, markupsafe._speedups, PIL._avif, PIL._imagingmath, PIL._webp, psutil._psutil_linux, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing (total: 63)
/nix/store/83nc9lvg1akda26rqffcnvbxvm4lh7ln-pytest-check-hook/nix-support/setup-hook: line 23:  8269 Aborted                    (core dumped) /nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.gradio
<pre>  Binary file &quot;/nix/store/7mdi8kqmsbc5kvagjg5pkvabz2rdbha4-python3.14-polars-1.36.1/lib/python3.14/site-packages/_polars_runtime_32/_polars_runtime.abi3.so&quot;, at +0x7aa540 [0x7fffcf0aa540]
  Binary file &quot;/nix/store/7mdi8kqmsbc5kvagjg5pkvabz2rdbha4-python3.14-polars-1.36.1/lib/python3.14/site-packages/_polars_runtime_32/_polars_runtime.abi3.so&quot;, at +0x7a9614 [0x7fffcf0a9614]
  Binary file &quot;/nix/store/7mdi8kqmsbc5kvagjg5pkvabz2rdbha4-python3.14-polars-1.36.1/lib/python3.14/site-packages/_polars_runtime_32/_polars_runtime.abi3.so&quot;, at +0x6c3e3ec [0x7fffd553e3ec]
  Binary file &quot;/nix/store/7mdi8kqmsbc5kvagjg5pkvabz2rdbha4-python3.14-polars-1.36.1/lib/python3.14/site-packages/_polars_runtime_32/_polars_runtime.abi3.so&quot;, at +0x588ae44 [0x7fffd418ae44]
  Binary file &quot;/nix/store/7mdi8kqmsbc5kvagjg5pkvabz2rdbha4-python3.14-polars-1.36.1/lib/python3.14/site-packages/_polars_runtime_32/_polars_runtime.abi3.so&quot;, at PyInit__polars_runtime+0x14 [0x7fffd405dda0]
  Binary file &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x337628 [0x7ffff7b57628]
  Binary file &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x340b30 [0x7ffff7b60b30]
  Binary file &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x3414c4 [0x7ffff7b614c4]
  Binary file &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x6810 [0x7ffff7af5ab0]
  Binary file &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x2e05cc [0x7ffff7b005cc]
  Binary file &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10cd5c [0x7ffff792cd5c]
  Binary file &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at PyObject_CallMethodObjArgs+0xc0 [0x7ffff792d9a0]
  Binary file &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at PyImport_ImportModuleLevelObject+0x784 [0x7ffff7b5ed88]
  Binary file &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyEval_ImportName+0x120 [0x7ffff7b02340]
  Binary file &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x41a8 [0x7ffff7af3448]
  Binary file &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x2e0704 [0x7ffff7b00704]
  &lt;truncated rest of calls&gt;

Extension modules: _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, yaml._yaml, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, audioop._audioop, markupsafe._speedups, PIL._avif, PIL._imagingmath, PIL._webp, psutil._psutil_linux, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing (total: 63)
/nix/store/x4z93i9kzpxlc08xdlc9xwsgz789dk21-pytest-check-hook/nix-support/setup-hook: line 23:  8267 Aborted                    (core dumped) /nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
