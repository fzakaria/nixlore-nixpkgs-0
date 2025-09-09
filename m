From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langsmith: 0.4.20 -> 0.4.27
Date: Tue, 09 Sep 2025 17:21:53 +0000
Message-ID: <441429.c3271633268@nixpkgs.nixlore.dev>
In-Reply-To: <441429@nixpkgs.nixlore.dev>
References: <441429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441429#issuecomment-3271633268
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441429`
Commit: `6912033ec8e32c25cdbc20141f05f84976462b88`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist

  :white_check_mark: 142 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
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
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist

---

Error logs: `aarch64-darwin`

python312Packages.mmengine
<pre>tests/test_strategies/test_fsdp.py sss                                   [ 85%]
tests/test_structures/test_data_element.py ..s................           [ 87%]
tests/test_structures/test_instance_data.py ....                         [ 87%]
tests/test_structures/test_label_data.py s..                             [ 88%]
tests/test_structures/test_pixel_data.py ...                             [ 88%]
tests/test_testing/test_compare.py ...........                           [ 89%]
tests/test_testing/test_runner_test_case.py .....                        [ 90%]
tests/test_utils/test_dl_utils/test_get_env.py .                         [ 90%]
tests/test_utils/test_dl_utils/test_setup_env.py F                       [ 90%]
tests/test_utils/test_dl_utils/test_time_counter.py ..                   [ 90%]
tests/test_utils/test_dl_utils/test_torch_ops.py .                       [ 90%]
tests/test_utils/test_dl_utils/test_trace.py .                           [ 90%]
tests/test_utils/test_manager.py ...                                     [ 91%]
tests/test_utils/test_package_utils.py ..                                [ 91%]
tests/test_utils/test_progressbar.py .ss...                              [ 92%]
tests/test_utils/test_progressbar_rich.py ...                            [ 92%]
tests/test_utils/test_timer.py sss                                       [ 92%]
tests/test_visualizer/test_vis_backend.py .............................. [ 96%]
......sssssss                                                            [ 97%]
tests/test_visualizer/test_visualizer.py .........../nix/store/pirbgc173l51ckzp6wn5nbhs55hrfnhd-pytest-check-hook/nix-support/setup-hook: line 23: 38781 Trace/BPT trap: 5          /nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.mmengine
<pre>tests/test_strategies/test_fsdp.py sss                                   [ 85%]
tests/test_structures/test_data_element.py ..s................           [ 87%]
tests/test_structures/test_instance_data.py ....                         [ 87%]
tests/test_structures/test_label_data.py s..                             [ 88%]
tests/test_structures/test_pixel_data.py ...                             [ 88%]
tests/test_testing/test_compare.py ...........                           [ 89%]
tests/test_testing/test_runner_test_case.py .....                        [ 90%]
tests/test_utils/test_dl_utils/test_get_env.py .                         [ 90%]
tests/test_utils/test_dl_utils/test_setup_env.py F                       [ 90%]
tests/test_utils/test_dl_utils/test_time_counter.py ..                   [ 90%]
tests/test_utils/test_dl_utils/test_torch_ops.py .                       [ 90%]
tests/test_utils/test_dl_utils/test_trace.py .                           [ 90%]
tests/test_utils/test_manager.py ...                                     [ 91%]
tests/test_utils/test_package_utils.py ..                                [ 91%]
tests/test_utils/test_progressbar.py .ss...                              [ 92%]
tests/test_utils/test_progressbar_rich.py ...                            [ 92%]
tests/test_utils/test_timer.py sss                                       [ 92%]
tests/test_visualizer/test_vis_backend.py .............................. [ 96%]
......sssssss                                                            [ 97%]
tests/test_visualizer/test_visualizer.py .........../nix/store/qdrglwjx34v2bi7dk5axc6rqa7qp65c6-pytest-check-hook/nix-support/setup-hook: line 23:  6779 Trace/BPT trap: 5          /nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/bin/python3.13 "${flagsArray[@]}"</pre>
