From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langsmith: 0.5.1 -> 0.6.4
Date: Sun, 18 Jan 2026 18:34:54 +0000
Message-ID: <478802.c3765585419@nixpkgs.nixlore.dev>
In-Reply-To: <478802@nixpkgs.nixlore.dev>
References: <478802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478802#issuecomment-3765585419
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478802`
Commit: [`5b96ac878a033349ebf654164c77002db0d36731`](https://github.com/NixOS/nixpkgs/commit/5b96ac878a033349ebf654164c77002db0d36731)
Merged: [`e9f0cc1b271ec5159766408db2483185307a58be`](https://github.com/NixOS/nixpkgs/commit/e9f0cc1b271ec5159766408db2483185307a58be)

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist
- python314Packages.executorch
- python314Packages.executorch.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.torchtune
- python314Packages.torchtune.dist

  :white_check_mark: 153 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- nixpkgs-manual
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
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
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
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
- python314Packages.langgraph.dist
- python314Packages.langsmith
- python314Packages.langsmith.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.shiny
- python314Packages.shiny.dist

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- open-webui
- open-webui.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.torchtune
- python314Packages.torchtune.dist

  :white_check_mark: 151 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- nixpkgs-manual
- pentestgpt
- pentestgpt.dist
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
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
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
- python314Packages.langgraph.dist
- python314Packages.langsmith
- python314Packages.langsmith.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.shiny
- python314Packages.shiny.dist

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- open-webui
- open-webui.dist

  :x: 8 packages failed to build:

- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.torchtune
- python314Packages.torchtune.dist

  :white_check_mark: 151 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- nixpkgs-manual
- pentestgpt
- pentestgpt.dist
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
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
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
- python314Packages.langgraph.dist
- python314Packages.langsmith
- python314Packages.langsmith.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.shiny
- python314Packages.shiny.dist

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/flex_flat_util.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/registry.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/grpc.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/detached_buffer.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/buffer_ref.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/flatbuffers-config.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/BuildFlatBuffers.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/flatbuffers-config-version.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/bin/flatc
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/FlatcTargets-noconfig.cmake
[  3%] Completed &#x27;flatbuffers_ep&#x27;
[  3%] Built target flatbuffers_ep
[  3%] Linking CXX static library libeigen_blas.a
[  3%] Built target eigen_blas
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/l49d16mmf8q7fjjpyb5fm9kk7shilhnn-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.langchain-mongodb
<pre>/nix/store/n97z68q3jaakklzzpa57j9481hh0c1vm-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/callbacks/manager.py:32: in &lt;module&gt;
    from langchain_core.messages import BaseMessage, get_buffer_string
/nix/store/n97z68q3jaakklzzpa57j9481hh0c1vm-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/messages/__init__.py:6: in &lt;module&gt;
    from langchain_core.utils.utils import LC_AUTO_PREFIX, LC_ID_PREFIX, ensure_id
/nix/store/n97z68q3jaakklzzpa57j9481hh0c1vm-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/utils/utils.py:19: in &lt;module&gt;
    from langchain_core.utils.pydantic import (
/nix/store/n97z68q3jaakklzzpa57j9481hh0c1vm-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/utils/pydantic.py:41: in &lt;module&gt;
    from pydantic.v1 import BaseModel as BaseModelV1
/nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/__init__.py:138: in &lt;module&gt;
    warnings.warn(
E   UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3.14 or greater.
=========================== short test summary info ============================
ERROR tests/unit_tests/test_cache.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_chat_message_histories.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_imports.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_retrievers.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_tools.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_vectorstores.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 6 errors in 1.49s ===============================</pre>

---

Error logs: `aarch64-linux`

python314Packages.langchain-mongodb
<pre>/nix/store/ljjpz4xsqwjgxndj01yilr5baky2b1bh-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/callbacks/manager.py:32: in &lt;module&gt;
    from langchain_core.messages import BaseMessage, get_buffer_string
/nix/store/ljjpz4xsqwjgxndj01yilr5baky2b1bh-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/messages/__init__.py:6: in &lt;module&gt;
    from langchain_core.utils.utils import LC_AUTO_PREFIX, LC_ID_PREFIX, ensure_id
/nix/store/ljjpz4xsqwjgxndj01yilr5baky2b1bh-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/utils/utils.py:19: in &lt;module&gt;
    from langchain_core.utils.pydantic import (
/nix/store/ljjpz4xsqwjgxndj01yilr5baky2b1bh-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/utils/pydantic.py:41: in &lt;module&gt;
    from pydantic.v1 import BaseModel as BaseModelV1
/nix/store/d6i0bjhwax4bwazvspan434zdmm6wndb-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/__init__.py:138: in &lt;module&gt;
    warnings.warn(
E   UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3.14 or greater.
=========================== short test summary info ============================
ERROR tests/unit_tests/test_cache.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_chat_message_histories.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_imports.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_retrievers.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_tools.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_vectorstores.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 6 errors in 0.64s ===============================</pre>

---

Error logs: `aarch64-darwin`

python314Packages.langchain-mongodb
<pre>/nix/store/afwphacnyax1jvxdm8zbp2svyp9q8fd2-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/callbacks/manager.py:32: in &lt;module&gt;
    from langchain_core.messages import BaseMessage, get_buffer_string
/nix/store/afwphacnyax1jvxdm8zbp2svyp9q8fd2-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/messages/__init__.py:6: in &lt;module&gt;
    from langchain_core.utils.utils import LC_AUTO_PREFIX, LC_ID_PREFIX, ensure_id
/nix/store/afwphacnyax1jvxdm8zbp2svyp9q8fd2-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/utils/utils.py:19: in &lt;module&gt;
    from langchain_core.utils.pydantic import (
/nix/store/afwphacnyax1jvxdm8zbp2svyp9q8fd2-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/utils/pydantic.py:41: in &lt;module&gt;
    from pydantic.v1 import BaseModel as BaseModelV1
/nix/store/2p20k2cy8cv4bnh90lj5lma3fzwf17r5-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/__init__.py:138: in &lt;module&gt;
    warnings.warn(
E   UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3.14 or greater.
=========================== short test summary info ============================
ERROR tests/unit_tests/test_cache.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_chat_message_histories.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_imports.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_retrievers.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_tools.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_vectorstores.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 6 errors in 0.63s ===============================</pre>
