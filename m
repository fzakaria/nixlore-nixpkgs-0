From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.14.11 -> 0.14.13
Date: Fri, 16 Jan 2026 00:00:33 +0000
Message-ID: <480494.c3757431586@nixpkgs.nixlore.dev>
In-Reply-To: <480494@nixpkgs.nixlore.dev>
References: <480494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480494#issuecomment-3757431586
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480494`
Commit: `a16b54a4caf11bad18d2b9617e4fb618575f83f7`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.spyder
- python313Packages.spyder.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- spyder
- spyder.dist

  :x: 32 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- maigret
- maigret.dist
- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.compliance-trestle
- python314Packages.compliance-trestle.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 134 packages built:

- babeldoc
- babeldoc.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- datamodel-code-generator (python313Packages.datamodel-code-generator)
- datamodel-code-generator.dist (python313Packages.datamodel-code-generator.dist)
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- freecad
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- masklint
- mcp-proxy
- mcp-proxy.dist
- mistral-vibe
- mistral-vibe.dist
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- open-webui
- open-webui.dist
- openapi-python-client
- openapi-python-client.dist
- powerview
- powerview.dist
- pyhanko-cli
- pyhanko-cli.dist
- python313Packages.compliance-trestle
- python313Packages.compliance-trestle.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.ifcopenshell
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.mypy-boto3-builder
- python313Packages.mypy-boto3-builder.dist
- python313Packages.nixpkgs-plugin-update
- python313Packages.nixpkgs-plugin-update.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.pytest-examples
- python313Packages.pytest-examples.dist
- python313Packages.pytest-ruff
- python313Packages.pytest-ruff.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.ruff
- python313Packages.ruff.dist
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
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata-pydantic
- python313Packages.xsdata-pydantic.dist
- python313Packages.xsdata.dist
- python314Packages.datamodel-code-generator
- python314Packages.datamodel-code-generator.dist
- python314Packages.django-mcp-server
- python314Packages.django-mcp-server.dist
- python314Packages.mcp
- python314Packages.mcp.dist
- python314Packages.mcpadapt
- python314Packages.mcpadapt.dist
- python314Packages.mypy-boto3-builder
- python314Packages.mypy-boto3-builder.dist
- python314Packages.nixpkgs-plugin-update
- python314Packages.nixpkgs-plugin-update.dist
- python314Packages.openai-agents
- python314Packages.openai-agents.dist
- python314Packages.pytest-examples
- python314Packages.pytest-examples.dist
- python314Packages.pytest-ruff
- python314Packages.pytest-ruff.dist
- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-ruff.dist
- python314Packages.ruff
- python314Packages.ruff.dist
- python314Packages.semgrep
- python314Packages.semgrep.dist
- python314Packages.whispers
- python314Packages.whispers.dist
- rembg
- rembg.dist
- route-detect
- route-detect.dist
- ruff
- sasview
- sasview.dist
- swaggerhole
- swaggerhole.dist
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- vimPluginsUpdater
- vllm
- vllm.dist
- vscode-extensions.charliermarsh.ruff
- vunnel
- vunnel.dist

---

Error logs: `x86_64-linux`

atopile
<pre>  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/core/test_mif_connect.py::test_loooooong_chain - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED test/libs/kicad/test_fileformats.py::test_dump_load_equality[C_kicad_netlist_file-path2] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
= 2 failed, 1341 passed, 26 skipped, 21 xfailed, 4 warnings in 170.63s (0:02:50) =</pre>

maigret
<pre>E       assert 0.4986538887023926 &lt; 0.3
E        +  where 0.4986538887023926 = &lt;maigret.executors.AsyncioProgressbarExecutor object at 0x7ffff40fda90&gt;.execution_time

tests/test_executors.py:39: AssertionError
------------------------------ Captured log setup ------------------------------
ERROR    root:conftest.py:60 Removed test reports []
----------------------------- Captured stdout call -----------------------------

Searching |████████████████                        | ▁▃▅ 4/10 [40%] in 0s (~0s,
Searching |████████████████                        | ▂▄▆ 4/10 [40%] in 0s (~0s,
Searching |████████████████                        | ▃▅▇ 4/10 [40%] in 0s (~0s,
Searching |████████████████████████████            | ▄▆█ 7/10 [70%] in 0s (~0s,
Searching |████████████████████████████            | ▅▇▇ 7/10 [70%] in 0s (~0s,
Searching |████████████████████████████            | ▆█▆ 7/10 [70%] in 0s (~0s,
Searching |████████████████████████████████████████| 10/10 [100%] in 0.2s (163.2
---------------------------- Captured log teardown -----------------------------
ERROR    root:conftest.py:60 Removed test reports []
=========================== short test summary info ============================
FAILED tests/test_executors.py::test_asyncio_progressbar_executor - assert 0.4986538887023926 &lt; 0.3
=========== 1 failed, 61 passed, 1 skipped, 10 deselected in 10.08s ============</pre>

python313Packages.fastmcp
<pre>
tests/test_mcp_config.py:639
  /build/source/tests/test_mcp_config.py:639: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3)

tests/deprecated/test_exclude_args.py::test_tool_exclude_args_in_tool_manager
tests/deprecated/test_exclude_args.py::test_tool_exclude_args_without_default_value_raises_error
tests/deprecated/test_exclude_args.py::test_add_tool_method_exclude_args
tests/deprecated/test_exclude_args.py::test_tool_functionality_with_exclude_args
tests/deprecated/test_exclude_args.py::test_exclude_args_with_non_serializable_type
  /nix/store/mf656n9wg2yy7z4hsls13w4ldsy7wy81-python3.13-fastmcp-2.14.3/lib/python3.13/site-packages/fastmcp/tools/tool.py:212: DeprecationWarning: The `exclude_args` parameter is deprecated as of FastMCP 2.14. Use dependency injection with `Depends()` instead for better lifecycle management. See https://gofastmcp.com/servers/dependencies for examples.
    return FunctionTool.from_function(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/server/middleware/test_rate_limiting.py::TestRateLimitingMiddlewareIntegration::test_rate_limiting_with_different_operations - Failed: DID NOT RAISE &lt;class &#x27;fastmcp.exceptions.ToolError&#x27;&gt;
FAILED tests/server/middleware/test_rate_limiting.py::TestRateLimitingMiddlewareIntegration::test_global_rate_limiting - Failed: DID NOT RAISE &lt;class &#x27;fastmcp.exceptions.ToolError&#x27;&gt;
FAILED tests/server/middleware/test_rate_limiting.py::TestRateLimitingMiddlewareIntegration::test_rate_limiting_recovery_over_time - Failed: DID NOT RAISE &lt;class &#x27;fastmcp.exceptions.ToolError&#x27;&gt;
FAILED tests/server/openapi/test_performance_comparison.py::TestPerformanceComparison::test_server_initialization_performance - AssertionError: New implementation should initialize in under 100ms, got 0....
= 4 failed, 3144 passed, 60 deselected, 13 xfailed, 1 xpassed, 8 warnings in 806.41s (0:13:26) =</pre>

python313Packages.reflex
<pre>  /build/source/reflex/utils/types.py:382: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:384: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /build/source/reflex/state.py:1910: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_expire - reflex.utils.exceptions.LockExpiredError: Lock expired for token 35f17f1d-2...
FAILED tests/units/test_state.py::test_state_manager_lock_expire_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token c670da6e-5...
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token d1d93292-4...
= 3 failed, 3501 passed, 17 skipped, 31 deselected, 75 warnings in 194.06s (0:03:14) =</pre>

python314Packages.atopile
<pre>test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/core/test_mif_connect.py::test_loooooong_chain - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED test/libs/kicad/test_fileformats.py::test_parser_netlist - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED test/libs/kicad/test_fileformats.py::test_dump_load_equality[C_kicad_sch_file-path5] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED test/libs/kicad/test_fileformats.py::test_dump_load_equality[C_kicad_netlist_file-path2] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED test/exporters/schematic/kicad/test_schematic_transformer.py::test_insert_symbol - Failed: Timeout (&gt;10.0s) from pytest-timeout.
= 5 failed, 1338 passed, 26 skipped, 21 xfailed, 4 warnings in 220.59s (0:03:40) =</pre>

python314Packages.compliance-trestle
<pre>    # control_d1 - \[\] this is control d1

tests/trestle/core/commands/author/catalog_test.py:682
  /build/source/tests/trestle/core/commands/author/catalog_test.py:682: SyntaxWarning: &quot;\[&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\[&quot;? A raw string is also an option.
    - \[a\] Part A

tests/trestle/core/commands/author/catalog_test.py:716
  /build/source/tests/trestle/core/commands/author/catalog_test.py:716: SyntaxWarning: &quot;\[&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\[&quot;? A raw string is also an option.
    - \[m\] Part M

tests/trestle/core/commands/author/prof_test.py:870
  /build/source/tests/trestle/core/commands/author/prof_test.py:870: SyntaxWarning: &quot;\[&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\[&quot;? A raw string is also an option.
    bad_text = &#x27;  - \[3.\] Count kangaroos.&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/trestle/core/models/interfaces_test.py - pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;poam&quot;
ERROR tests/trestle/tasks/ocp4_cis_profile_to_oscal_catalog_test.py - pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;name&quot;
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
=========== 1 skipped, 7 deselected, 26 warnings, 2 errors in 28.43s ===========</pre>

python314Packages.fastapi-mcp
<pre>
tests/test_mcp_simple_app.py: 14 warnings
  /build/source/tests/test_mcp_simple_app.py:21: DeprecationWarning: mount() is deprecated and will be removed in a future version. Use mount_http() for HTTP transport (recommended) or mount_sse() for SSE transport instead.
    mcp.mount()

tests/test_mcp_simple_app.py::test_custom_header_passthrough_to_tool_handler
  /build/source/tests/test_mcp_simple_app.py:33: DeprecationWarning: mount() is deprecated and will be removed in a future version. Use mount_http() for HTTP transport (recommended) or mount_sse() for SSE transport instead.
    mcp.mount()

tests/test_types_validation.py::TestOAuthMetadata::test_model_dump_excludes_none
  /nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/main.py:464: UserWarning: Pydantic serializer warnings:
    PydanticSerializationUnexpectedValue(Expected `&lt;class &#x27;pydantic.networks.HttpUrl&#x27;&gt;` but got `&lt;class &#x27;str&#x27;&gt;` with value `&#x27;https://example.com&#x27;` - serialized value may not be as expected.)
    PydanticSerializationUnexpectedValue(Expected `&lt;class &#x27;pydantic.networks.HttpUrl&#x27;&gt;` but got `&lt;class &#x27;str&#x27;&gt;` with value `&#x27;https://example.com/auth&#x27;` - serialized value may not be as expected.)
    PydanticSerializationUnexpectedValue(Expected `&lt;class &#x27;pydantic.networks.HttpUrl&#x27;&gt;` but got `&lt;class &#x27;str&#x27;&gt;` with value `&#x27;https://example.com/token&#x27;` - serialized value may not be as expected.)
    return self.__pydantic_serializer__.to_python(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_http_real_transport.py::test_http_call_tool[asyncio-simple_fastapi_app] - RuntimeError: Server failed to start after 20 attempts
================== 82 passed, 481 warnings, 1 error in 54.59s ==================</pre>
