From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mcp: 1.26.0 -> 1.27.0; python3Packages.fastmcp: 3.2.3 -> 3.2.4
Date: Fri, 19 Jun 2026 21:09:19 +0000
Message-ID: <532679.c4754723917@nixpkgs.nixlore.dev>
In-Reply-To: <532679@nixpkgs.nixlore.dev>
References: <532679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532679#issuecomment-4754723917
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532679`
Commit: `8b16e7b102de4f78e1faf1d8b78d393097b5d26d`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 1 package failed to build:

- atopile (python313Packages.atopile)

  :white_check_mark: 54 packages built:

- crewai (python313Packages.crewai)
- glitchtip
- ha-mcp
- lasuite-docs
- lean-lsp-mcp
- litellm
- markitdown-mcp
- mcp-nixos
- mcp-proxy
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- minimax-coding-plan-mcp
- minimax-mcp
- mistral-vibe
- open-webui
- oterm
- pentestgpt
- powerview
- python313Packages.claude-agent-sdk
- python313Packages.django-mcp-server
- python313Packages.fastapi-mcp
- python313Packages.fastmcp
- python313Packages.gradio
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.openai-agents
- python313Packages.outlines
- semgrep (python313Packages.semgrep)
- python313Packages.smolagents
- python313Packages.txtai
- whispers (python313Packages.whispers)
- python314Packages.atopile
- python314Packages.claude-agent-sdk
- python314Packages.crewai
- python314Packages.django-mcp-server
- python314Packages.fastapi-mcp
- python314Packages.gradio
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openai-agents
- python314Packages.semgrep
- python314Packages.smolagents
- python314Packages.txtai
- python314Packages.whispers
- rembg
- route-detect
- swaggerhole
- tests.home-assistant-components.mcp
- tests.home-assistant-components.mcp_server
- vectorcode
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 8 packages failed to build:

- mcp-nixos
- mistral-vibe
- semgrep (python313Packages.semgrep)
- whispers (python313Packages.whispers)
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- swaggerhole

  :white_check_mark: 45 packages built:

- atopile (python313Packages.atopile)
- crewai (python313Packages.crewai)
- glitchtip
- ha-mcp
- lasuite-docs
- lean-lsp-mcp
- litellm
- markitdown-mcp
- mcp-proxy
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- minimax-coding-plan-mcp
- minimax-mcp
- open-webui
- oterm
- pentestgpt
- powerview
- python313Packages.claude-agent-sdk
- python313Packages.django-mcp-server
- python313Packages.fastapi-mcp
- python313Packages.fastmcp
- python313Packages.gradio
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.openai-agents
- python313Packages.outlines
- python313Packages.smolagents
- python313Packages.txtai
- python314Packages.atopile
- python314Packages.claude-agent-sdk
- python314Packages.crewai
- python314Packages.django-mcp-server
- python314Packages.fastapi-mcp
- python314Packages.gradio
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openai-agents
- python314Packages.smolagents
- python314Packages.txtai
- rembg
- tests.home-assistant-components.mcp
- tests.home-assistant-components.mcp_server

---
### `x86_64-darwin`

  :white_check_mark: 30 packages built:

- lean-lsp-mcp
- mcp-proxy
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- minimax-coding-plan-mcp
- minimax-mcp
- mistral-vibe
- pentestgpt
- powerview
- python313Packages.claude-agent-sdk
- python313Packages.django-mcp-server
- python313Packages.fastapi-mcp
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.openai-agents
- semgrep (python313Packages.semgrep)
- whispers (python313Packages.whispers)
- python314Packages.claude-agent-sdk
- python314Packages.django-mcp-server
- python314Packages.fastapi-mcp
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openai-agents
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- swaggerhole

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- mistral-vibe
- python313Packages.gradio
- python313Packages.smolagents
- python314Packages.gradio
- python314Packages.smolagents
- rembg

  :white_check_mark: 36 packages built:

- ha-mcp
- lean-lsp-mcp
- litellm
- markitdown-mcp
- mcp-nixos
- mcp-proxy
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- minimax-coding-plan-mcp
- minimax-mcp
- oterm
- pentestgpt
- powerview
- python313Packages.claude-agent-sdk
- python313Packages.django-mcp-server
- python313Packages.fastapi-mcp
- python313Packages.fastmcp
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.openai-agents
- python313Packages.outlines
- semgrep (python313Packages.semgrep)
- whispers (python313Packages.whispers)
- python314Packages.claude-agent-sdk
- python314Packages.django-mcp-server
- python314Packages.fastapi-mcp
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openai-agents
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- swaggerhole

---

atopile
<pre>
test/core/solver/test_literal_folding.py::test_regression_literal_folding
test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/vxir2djb4zn6z1s221bpcpw72q4aj66w-python3.13-hypothesis-6.151.10/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_regression_literal_folding
test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/vxir2djb4zn6z1s221bpcpw72q4aj66w-python3.13-hypothesis-6.151.10/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_regression_literal_folding
test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/vxir2djb4zn6z1s221bpcpw72q4aj66w-python3.13-hypothesis-6.151.10/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_muster.py::test_muster_non_direct_dependencies - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/build/logs/latest&#x27;
===== 1 failed, 1329 passed, 26 skipped, 21 xfailed, 8 warnings in 19.95s ======</pre>

---

Error logs: `aarch64-linux`

mcp-nixos
<pre>        if text_file is None:
            pytest.skip(&quot;no small text file found in first store entry&quot;)

        result = await _store_read(text_file, 2000)
&gt;       assert &quot;Error&quot; not in result
E       AssertionError: assert &#x27;Error&#x27; not in &#x27;File: /nix/... return None&#x27;
E
E         &#x27;Error&#x27; is contained here:
E           File: /nix/store/fapg2lj962jbqdzahfnpn9mvhrg8c1ji-python3.13-click-8.3.1/lib/python3.13/site-packages/click/globals.py
E           Size: 1.9 KB
E
E           from __future__ import annotations
E           ...
E
E         ...Full output truncated (66 lines hidden), use &#x27;-vv&#x27; to show

tests/test_store.py:264: AssertionError
=========================== short test summary info ============================
FAILED tests/test_store.py::TestStoreReadTextFile::test_read_text_file - AssertionError: assert &#x27;Error&#x27; not in &#x27;File: /nix/... return None&#x27;
================= 1 failed, 282 passed, 1 deselected in 4.40s ==================</pre>

mistral-vibe
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
9.37s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
7.98s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
6.59s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
6.39s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
5.76s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
5.58s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
4.95s call     tests/onboarding/test_ui_onboarding.py::test_ui_preserves_completed_browser_sign_in_during_success_delay
4.86s call     tests/onboarding/test_ui_onboarding.py::test_ui_retry_hides_old_sign_in_url_and_uses_fresh_attempt_url
4.82s call     tests/onboarding/test_ui_onboarding.py::test_ui_copies_browser_sign_in_url_when_help_text_is_clicked
4.80s call     tests/onboarding/test_ui_onboarding.py::test_ui_waits_for_browser_sign_in_cleanup_before_retrying
=========================== short test summary info ============================
FAILED tests/cli/textual_ui/test_message_queue_ui.py::test_bash_submitted_during_running_bash_is_queued - AssertionError: assert 0 == 1
 +  where 0 = len(MessageQueue(_items=[], _paused=False))
 +    where MessageQueue(_items=[], _paused=False) = VibeApp(title=&#x27;VibeApp&#x27;, classes={&#x27;-dark-mode&#x27;, &#x27;-theme-ansi-dark&#x27;}, pseudo_classes={&#x27;dark&#x27;, &#x27;ansi&#x27;, &#x27;focus&#x27;})._input_queue
=========== 1 failed, 4091 passed, 4 skipped, 25 warnings in 35.58s ============</pre>

semgrep
<pre>FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__new_code_files[baseline_subprojects0-new_filenames0-expected_changed_subprojects0] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__new_code_files[baseline_subprojects1-new_filenames1-expected_changed_subprojects1] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__new_code_files[baseline_subprojects2-new_filenames2-expected_changed_subprojects2] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects0-changed_filenames0-expected_changed_subprojects0] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects1-changed_filenames1-expected_changed_subprojects1] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects2-changed_filenames2-expected_changed_subprojects2] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects3-changed_filenames3-expected_changed_subprojects3] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_pypi_subproject_maps_files_to_subproject - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_multiple_subprojects_files_mapped_to_closest - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_npm_subproject_maps_js_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_files_outside_subproject_not_mapped - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_pypi_only_maps_python_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_npm_only_maps_js_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_mixed_ecosystems_map_correct_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_skips_subprojects_outside_scanning_roots - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_calls_rpc_for_subproject_with_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_combines_results_from_multiple_subprojects - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_handles_rpc_failure_gracefully - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_npm_subproject_uses_ts_language - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
= 75 failed, 1255 passed, 54 deselected, 1 xfailed, 1 xpassed, 5 warnings in 23.64s =</pre>

python314Packages.semgrep
<pre>FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__new_code_files[baseline_subprojects0-new_filenames0-expected_changed_subprojects0] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__new_code_files[baseline_subprojects1-new_filenames1-expected_changed_subprojects1] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__new_code_files[baseline_subprojects2-new_filenames2-expected_changed_subprojects2] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects0-changed_filenames0-expected_changed_subprojects0] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects1-changed_filenames1-expected_changed_subprojects1] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects2-changed_filenames2-expected_changed_subprojects2] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects3-changed_filenames3-expected_changed_subprojects3] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_pypi_subproject_maps_files_to_subproject - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_multiple_subprojects_files_mapped_to_closest - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_npm_subproject_maps_js_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_files_outside_subproject_not_mapped - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_pypi_only_maps_python_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_npm_only_maps_js_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_mixed_ecosystems_map_correct_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_skips_subprojects_outside_scanning_roots - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_calls_rpc_for_subproject_with_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_combines_results_from_multiple_subprojects - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_handles_rpc_failure_gracefully - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_npm_subproject_uses_ts_language - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
= 75 failed, 1255 passed, 54 deselected, 1 xfailed, 1 xpassed, 5 warnings in 24.93s =</pre>

---

python313Packages.gradio
<pre>      loop = asyncio.get_running_loop()
  RuntimeError: no running event loop

  During handling of the above exception, another exception occurred:

  Traceback (most recent call last):
    File &quot;/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/asyncio/events.py&quot;, line 36, in __init__
      def __init__(self, callback, args, loop, context=None):

  ResourceWarning: unclosed &lt;socket.socket fd=22, family=1, type=1, proto=0&gt;

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_mcp.py::test_x_gradio_user_mcp_gets_set - OSError: Cannot find empty port in range: 7860-7959. You can specify a different port by setting the GRADIO_SERVER_PORT environment variable or passing the `server_port` parameter to `launch()`.
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
==== 1 failed, 416 passed, 236 deselected, 4 xfailed, 82 warnings in 18.66s ====</pre>

python314Packages.gradio
<pre>test/test_mcp.py:392
  /nix/var/nix/builds/nix-6524-740671277/source/test/test_mcp.py:392: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_theme_sharing.py:420
  /nix/var/nix/builds/nix-6524-740671277/source/test/test_theme_sharing.py:420: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_helpers.py::TestProcessExamples::test_raise_helpful_error_message_if_providing_partial_examples
test/test_helpers.py::TestProcessExamples::test_raise_helpful_error_message_if_providing_partial_examples
test/test_helpers.py::TestProcessExamples::test_raise_helpful_error_message_if_providing_partial_examples
test/test_helpers.py::TestProcessExamples::test_raise_helpful_error_message_if_providing_partial_examples
  /nix/var/nix/builds/nix-6524-740671277/source/gradio/utils.py:1001: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    elif asyncio.iscoroutinefunction(f):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_mcp.py::test_x_gradio_user_mcp_gets_set - OSError: Cannot find empty port in range: 7860-7959. You can specify a different port by setting the GRADIO_SERVER_PORT environment variable or passing the `server_port` parameter to `launch()`.
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
==== 1 failed, 416 passed, 236 deselected, 4 xfailed, 17 warnings in 19.96s ====</pre>
