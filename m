From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langsmith: 0.7.22 -> 0.7.25
Date: Sun, 05 Apr 2026 16:40:23 +0000
Message-ID: <506544.c4189165346@nixpkgs.nixlore.dev>
In-Reply-To: <506544@nixpkgs.nixlore.dev>
References: <506544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506544#issuecomment-4189165346
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506544`
Commit: `78932a8d4d87547721f0d32f12636344d410f3c6`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.great-tables
- python313Packages.great-tables.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist

  :white_check_mark: 156 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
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
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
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
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-chroma
- python314Packages.langchain-chroma.dist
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
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- python314Packages.langchain-groq
- python314Packages.langchain-groq.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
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
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.shiny
- python314Packages.shiny.dist

---

Error logs: `aarch64-darwin`

python313Packages.great-tables
<pre>    warnings.warn(&quot;PyArrow Table support is currently experimental.&quot;)

tests/test_text.py::test_html_class
tests/test_text.py::test_process_text_latex
  /nix/var/nix/b/7zclyg107c0iqrf9lkxdsavyd0/source/great_tables/_utils_render_latex.py:30: UserWarning: Using the `html()` helper function won&#x27;t convert HTML to LaTeX. Escaping HTML string instead.
    warnings.warn(msg)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 89 snapshots passed.
=========================== short test summary info ============================
SKIPPED [1] tests/data_color/test_data_color.py:92: Skipped
XFAIL tests/test__utils_nanoplots.py::test_nanoplot_unknown_plot_type
XFAIL tests/test_formats_nanoplots.py::test_generate_data_vals_fails_ambig
XFAIL tests/test_formats_nanoplots.py::test_nanoplot_ref_line_area
XFAIL tests/test_locations.py::test_resolve_loc_spanners_label_single
XFAIL tests/test_locations.py::test_resolve_loc_spanners_label[expr1]
XFAIL tests/test_locations.py::test_resolve_loc_spanner_labels[ids2-res2]
FAILED tests/test_export.py::test_html_string_generated_inline_css - AssertionError: assert [- snapshot] == [+ received]
1 failed, 1475 passed, 1 skipped, 7 deselected, 6 xfailed, 13 warnings in 29.06s</pre>

python314Packages.great-tables
<pre>    warnings.warn(&quot;PyArrow Table support is currently experimental.&quot;)

tests/test_text.py::test_html_class
tests/test_text.py::test_process_text_latex
  /nix/var/nix/b/07idi6g1bfp7cpigvgnv03506v/source/great_tables/_utils_render_latex.py:30: UserWarning: Using the `html()` helper function won&#x27;t convert HTML to LaTeX. Escaping HTML string instead.
    warnings.warn(msg)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 89 snapshots passed.
=========================== short test summary info ============================
SKIPPED [1] tests/data_color/test_data_color.py:92: Skipped
XFAIL tests/test__utils_nanoplots.py::test_nanoplot_unknown_plot_type
XFAIL tests/test_formats_nanoplots.py::test_generate_data_vals_fails_ambig
XFAIL tests/test_formats_nanoplots.py::test_nanoplot_ref_line_area
XFAIL tests/test_locations.py::test_resolve_loc_spanners_label_single
XFAIL tests/test_locations.py::test_resolve_loc_spanners_label[expr1]
XFAIL tests/test_locations.py::test_resolve_loc_spanner_labels[ids2-res2]
FAILED tests/test_export.py::test_html_string_generated_inline_css - AssertionError: assert [- snapshot] == [+ received]
1 failed, 1475 passed, 1 skipped, 7 deselected, 6 xfailed, 13 warnings in 23.83s</pre>
