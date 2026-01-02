From: "HONB-hexagon" <HONB-hexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: several fixes
Date: Fri, 02 Jan 2026 04:33:14 +0000
Message-ID: <475389.c3704446503@nixpkgs.nixlore.dev>
In-Reply-To: <475389@nixpkgs.nixlore.dev>
References: <475389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475389#issuecomment-3704446503
X-GitHub-Login: HONB-hexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475389`
Commit: `e47acf992e830556598dd4ca10aec10cbb78a46d`

---
### `x86_64-linux`

  :x: 46 packages failed to build:

- open-webui
- open-webui.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python314Packages.effdet
- python314Packages.effdet.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.sigstore
- python314Packages.sigstore.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.starlette-admin
- python314Packages.starlette-admin.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist

  :white_check_mark: 203 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- alpaca
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mcp-nixos
- mcp-nixos.dist
- mlflow-server
- mlflow-server.dist
- oterm
- oterm.dist
- pentestgpt
- pentestgpt.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.extra-streamlit-components
- python313Packages.extra-streamlit-components.dist
- python313Packages.extract-msg
- python313Packages.extract-msg.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.py-key-value-shared
- python313Packages.py-key-value-shared-test
- python313Packages.py-key-value-shared-test.dist
- python313Packages.py-key-value-shared.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.pytorch-tokenizers
- python313Packages.pytorch-tokenizers.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.rocksdict
- python313Packages.rocksdict.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.securesystemslib
- python313Packages.securesystemslib.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.sqlalchemy-file
- python313Packages.sqlalchemy-file.dist
- python313Packages.sqlmodel
- python313Packages.sqlmodel.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- python313Packages.starlette-admin
- python313Packages.starlette-admin.dist
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-avatar.dist
- python313Packages.streamlit-card
- python313Packages.streamlit-card.dist
- python313Packages.streamlit-echarts
- python313Packages.streamlit-echarts.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-kpi-card.dist
- python313Packages.streamlit-notify
- python313Packages.streamlit-notify.dist
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.tuf
- python313Packages.tuf.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vega
- python313Packages.vega.dist
- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.extract-msg
- python314Packages.extract-msg.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.open-clip-torch
- python314Packages.open-clip-torch.dist
- python314Packages.pgvector
- python314Packages.pgvector.dist
- python314Packages.py-key-value-shared-test
- python314Packages.py-key-value-shared-test.dist
- python314Packages.pyecharts
- python314Packages.pyecharts.dist
- python314Packages.pytorch-tokenizers
- python314Packages.pytorch-tokenizers.dist
- python314Packages.rocksdict
- python314Packages.rocksdict.dist
- python314Packages.securesystemslib
- python314Packages.securesystemslib.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.sqlalchemy-file
- python314Packages.sqlalchemy-file.dist
- python314Packages.sqlmodel
- python314Packages.sqlmodel.dist
- python314Packages.st-pages
- python314Packages.st-pages.dist
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-avatar.dist
- python314Packages.streamlit-card
- python314Packages.streamlit-card.dist
- python314Packages.streamlit-echarts
- python314Packages.streamlit-echarts.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.timm
- python314Packages.timm.dist
- python314Packages.tuf
- python314Packages.tuf.dist
- python314Packages.vega
- python314Packages.vega.dist
- rembg
- rembg.dist

---
### `aarch64-linux`

  :x: 44 packages failed to build:

- open-webui
- open-webui.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python314Packages.effdet
- python314Packages.effdet.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.sigstore
- python314Packages.sigstore.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.starlette-admin
- python314Packages.starlette-admin.dist
- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 201 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- alpaca
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mcp-nixos
- mcp-nixos.dist
- mlflow-server
- mlflow-server.dist
- oterm
- oterm.dist
- pentestgpt
- pentestgpt.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.extra-streamlit-components
- python313Packages.extra-streamlit-components.dist
- python313Packages.extract-msg
- python313Packages.extract-msg.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.py-key-value-shared
- python313Packages.py-key-value-shared-test
- python313Packages.py-key-value-shared-test.dist
- python313Packages.py-key-value-shared.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.pytorch-tokenizers
- python313Packages.pytorch-tokenizers.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.rocksdict
- python313Packages.rocksdict.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.securesystemslib
- python313Packages.securesystemslib.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.sqlalchemy-file
- python313Packages.sqlalchemy-file.dist
- python313Packages.sqlmodel
- python313Packages.sqlmodel.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- python313Packages.starlette-admin
- python313Packages.starlette-admin.dist
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-avatar.dist
- python313Packages.streamlit-card
- python313Packages.streamlit-card.dist
- python313Packages.streamlit-echarts
- python313Packages.streamlit-echarts.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-kpi-card.dist
- python313Packages.streamlit-notify
- python313Packages.streamlit-notify.dist
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.tuf
- python313Packages.tuf.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vega
- python313Packages.vega.dist
- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.extract-msg
- python314Packages.extract-msg.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.open-clip-torch
- python314Packages.open-clip-torch.dist
- python314Packages.pgvector
- python314Packages.pgvector.dist
- python314Packages.py-key-value-shared-test
- python314Packages.py-key-value-shared-test.dist
- python314Packages.pyecharts
- python314Packages.pyecharts.dist
- python314Packages.pytorch-tokenizers
- python314Packages.pytorch-tokenizers.dist
- python314Packages.rocksdict
- python314Packages.rocksdict.dist
- python314Packages.securesystemslib
- python314Packages.securesystemslib.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.sqlalchemy-file
- python314Packages.sqlalchemy-file.dist
- python314Packages.sqlmodel
- python314Packages.sqlmodel.dist
- python314Packages.st-pages
- python314Packages.st-pages.dist
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-avatar.dist
- python314Packages.streamlit-card
- python314Packages.streamlit-card.dist
- python314Packages.streamlit-echarts
- python314Packages.streamlit-echarts.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.timm
- python314Packages.timm.dist
- python314Packages.tuf
- python314Packages.tuf.dist
- python314Packages.vega
- python314Packages.vega.dist
- rembg
- rembg.dist

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>[ 12%] Building C object src/runtime/CMakeFiles/flatccrt.dir/verifier.c.o
[ 15%] Building C object src/runtime/CMakeFiles/flatccrt.dir/json_parser.c.o
[ 18%] Building C object src/runtime/CMakeFiles/flatccrt.dir/json_printer.c.o
In file included from /build/executorch/third-party/flatcc/include/flatcc/portable/pprintfp.h:17,
                 from /build/executorch/third-party/flatcc/src/runtime/json_printer.c:26:
/build/executorch/third-party/flatcc/include/flatcc/portable/grisu3_print.h: In function ‘grisu3_print_nan’:
/build/executorch/third-party/flatcc/include/flatcc/portable/grisu3_print.h:186:33: error: initializer-string for array of ‘char’ truncates NUL terminator but destination lacks ‘nonstring’ attribute (17 chars into 16 available) [-Werror=unterminated-string-initialization]
  186 |     static char hexdigits[16] = &quot;0123456789ABCDEF&quot;;
      |                                 ^~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[6]: *** [src/runtime/CMakeFiles/flatccrt.dir/build.make:149: src/runtime/CMakeFiles/flatccrt.dir/json_printer.c.o] Error 1
make[5]: *** [CMakeFiles/Makefile2:152: src/runtime/CMakeFiles/flatccrt.dir/all] Error 2
make[4]: *** [Makefile:136: all] Error 2
make[3]: *** [third-party/CMakeFiles/flatcc_ep.dir/build.make:86: third-party/flatcc_ep/src/flatcc_ep-stamp/flatcc_ep-build] Error 2
make[2]: *** [CMakeFiles/Makefile2:1213: third-party/CMakeFiles/flatcc_ep.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/l49d16mmf8q7fjjpyb5fm9kk7shilhnn-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2
ERROR Backend subprocess exited when trying to invoke build_wheel
[nixbuild.net] Build 5564256 finished in 2 minutes with status &#x27;build_failed&#x27;. Max memory usage was 2.8 of 7.0 GB. Average CPU utilization was 46% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/5564256?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgzYGL1wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEODO0wISJAgAEiAUggZpLCq5gT-w13zIR0xoSuyYup5XsTb5Z1tp2DQsbBpAY2YNtnB-EkFt20zAAZCyqQK3SnusiD0Fk7t43_aj6DNosKjCGrjWrFUjMuYd9j-mQoP4XVaitTeR7KG1Z2OxDCIiCiDwag-ilRf9VGyaS_fXhQaLOAiR-LxrRWCgwOpRYw0ROQ==</pre>

python314Packages.gradio
<pre>42:   &lt;div&gt;
&lt;--- Last few GCs ---&gt;
[4877:0x555558f8c000]    21464 ms: Scavenge (interleaved) 2030.3 (2040.6) -&gt; 2030.1 (2051.1) MB, pooled: 0 MB, 16.44 / 0.00 ms  (average mu = 0.244, current mu = 0.203) allocation failure;
[4877:0x555558f8c000]    22652 ms: Mark-Compact (reduce) 2041.1 (2055.4) -&gt; 2039.8 (2047.4) MB, pooled: 0 MB, 112.54 / 0.00 ms  (+ 911.7 ms in 157 steps since start of marking, biggest step 8.9 ms, walltime since start of marking 1062 ms) (average mu = 0.
FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
----- Native stack trace -----
 1: 0x555555744f60 node::OOMErrorHandler(char const*, v8::OOMDetails const&amp;) [node]
 2: 0x555555c17ef0  [node]
 3: 0x555555c17ff6  [node]
 4: 0x555555f0ed17  [node]
 5: 0x555555f0ed4b  [node]
 6: 0x555555f0f10b  [node]
 7: 0x555555f232ec  [node]
 8: 0x555555f275f0  [node]
 9: 0x555556b35fb3  [node]
/build/source/js/spa:
 ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  @self/spa@1.0.2 build: `vite build --mode production --emptyOutDir --emptyOutDir`
Command failed with signal &quot;SIGABRT&quot;
 ELIFECYCLE  Command failed with exit code 134.
[nixbuild.net] Build 5564156 finished in 5 minutes with status &#x27;build_failed&#x27;. Max memory usage was 12.6 of 14.0 GB. Average CPU utilization was 49% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/5564156?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg6_-K1wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEPzN0wISJAgAEiDPzLUrmJ_zUzRpIz4ZbXiPcR3sgwmRk48eNDxu00o50xpA_Heky_jm1KUkNhFOJhkJIG_B9hM8b0YXrTvS6BAhZkFEJri_CepdUQIR_YHmnDNHfJXD72zSOQS4lArvudipByIiCiAqjcsogZzZ1V9k8A5ygais_TPzHs92MRT5iohwv11Z7g==</pre>

python314Packages.starlette-admin
<pre>tests/test_i18n.py::test_date_formats
  /nix/store/734vd6kg4ry4kc8wjwk5xx2ldps3fn8j-python3.14-arrow-1.3.0/lib/python3.14/site-packages/arrow/arrow.py:1150: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    utc = dt_datetime.utcnow().replace(tzinfo=dateutil_tz.tzutc())
tests/sqla/test_sqlmodel.py::test_create
tests/sqla/test_sqlmodel.py::test_create_validation_error
tests/sqla/test_sqlmodel.py::test_edit
tests/sqla/test_sqlmodel.py::test_edit_validation_error
tests/sqla/test_sqlmodel.py::test_create_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_edit_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_create_with_has_many_relationships
  /build/source/starlette_admin/contrib/sqlmodel/view.py:31: PydanticDeprecatedSince20: The `validate` method is deprecated; use `model_validate` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    self.model.validate(
tests/sqla/test_sync_engine.py: 71 warnings
  /nix/store/g04mvs9bnvq4dnc0v62ifkvgdajnrach-python3.14-sqlalchemy-file-0.6.0/lib/python3.14/site-packages/sqlalchemy_file/file.py:124: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self[&quot;uploaded_at&quot;] = datetime.utcnow().isoformat()
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_converters.py::test_not_supported_annotation - AssertionError: Regex pattern did not match.
============ 1 failed, 186 passed, 3 skipped, 122 warnings in 4.49s ============
[nixbuild.net] Build 5564132 finished in 10 seconds with status &#x27;build_failed&#x27;. Max memory usage was 0.8 of 7.0 GB. Average CPU utilization was 46% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/5564132?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg8vyK1wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEOTN0wISJAgAEiDQpoK6VD1Tb0sU8M_R_TiPgF9FjTqdo_zmZRFtKRhJCxpAodb55ivSKC-MgjYwrP8ofNGXSEBm6Cz1fU9Kj5i3elHbl7t9ApA4uIOJDK_EC_XRq-jJX3OZACUx-mJE432qDCIiCiCt3mHnyJTpbPj0XKd66i5n3Zh7kz2XyTiCcF8bSlCzGw==</pre>

---

Error logs: `aarch64-linux`

python314Packages.gradio
<pre>41:   &gt;&lt;/button&gt;
42:   &lt;div&gt;
&lt;--- Last few GCs ---&gt;
[4878:0xfffff4190000]    48349 ms: Mark-Compact (reduce) 2041.7 (2055.6) -&gt; 2040.4 (2048.3) MB, pooled: 0 MB, 903.04 / 0.00 ms  (+ 788.9 ms in 142 steps since start of marking, biggest step 8.6 ms, walltime since start of marking 1812 ms) (average mu = 0.[4878:0xfffff4190000]    51084 ms: Mark-Compact 2041.5 (2048.3) -&gt; 2041.0 (2051.3) MB, pooled: 0 MB, 2724.33 / 0.00 ms  (average mu = 0.120, current mu = 0.004) allocation failure; scavenge might not succeed
FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
----- Native stack trace -----
 1: 0xaaaaaadedfac node::OOMErrorHandler(char const*, v8::OOMDetails const&amp;) [node]
 2: 0xaaaaab25b6ac  [node]
 3: 0xaaaaab25b7e0  [node]
 4: 0xaaaaab57029c  [node]
 5: 0xaaaaab5702d0  [node]
 6: 0xaaaaab570764  [node]
 7: 0xaaaaab584734  [node]
 8: 0xaaaaab588ae4  [node]
 9: 0xaaaaac19b4c0  [node]
/build/source/js/spa:
 ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  @self/spa@1.0.2 build: `vite build --mode production --emptyOutDir --emptyOutDir`
Command failed with signal &quot;SIGABRT&quot;
 ELIFECYCLE  Command failed with exit code 134.
[nixbuild.net] Build 5564193 finished in 8 minutes with status &#x27;build_failed&#x27;. Max memory usage was 12.6 of 14.0 GB. Average CPU utilization was 61% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/5564193?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgzoGL1wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEKHO0wISJAgAEiATjw_DM2wO3OaUzU3qIjnVfzDvhJcWoudjR5fKEzRS0xpAMbjVGdm0sSguZxVWJELHOttvbrrEAFp2ock-hVsICh4t2G6ClULETD7E9WFlUL1nXtfnOyZmginF49xSO_-HBSIiCiDW_ed9yXvC4yKgPy5gbm5FfK7_HDkfd1VMGsTeq-nvRg==</pre>

python314Packages.langgraph-cli
<pre>  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x53c8 [0xfffff7b14668]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x2e05cc [0xfffff7b205cc]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10def0 [0xfffff794def0]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x202230 [0xfffff7a42230]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x1e7078 [0xfffff7a27078]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xb8 [0xfffff794b738]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x57b4 [0xfffff7b14a54]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x2e05cc [0xfffff7b205cc]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10d28c [0xfffff794d28c]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x3078a0 [0xfffff7b478a0]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x5c4c [0xfffff7b14eec]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x2e05cc [0xfffff7b205cc]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10d28c [0xfffff794d28c]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x463238 [0xfffff7ca3238]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x398750 [0xfffff7bd8750]
  Binary file &quot;/nix/store/wjxpaix0cdpww0bldvzsq2d1bjc6g62b-glibc-2.40-66/lib/libc.so.6&quot;, at +0x913ec [0xfffff75d13ec]
  Binary file &quot;/nix/store/wjxpaix0cdpww0bldvzsq2d1bjc6g62b-glibc-2.40-66/lib/libc.so.6&quot;, at +0x10268c [0xfffff764268c]
Extension modules: zstandard.backend_c, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md (total: 4)
/nix/store/hxxqyjc5a2ind18m0b598nivl1wkg0k0-pytest-check-hook/nix-support/setup-hook: line 23:   252 Segmentation fault         /nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/bin/python3.14 &quot;${flagsArray[@]}&quot;
[nixbuild.net] Build 5564211 finished in 10 seconds with status &#x27;build_failed&#x27;. Max memory usage was 0.6 of 7.0 GB. Average CPU utilization was 37% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/5564211?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgr_6K1wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFELPO0wISJAgAEiDSVgayIobXLnqfV8TPB2CfF_K6nkaXJZSAB1SbvCLguRpAScPZN8W3L1EZZFBi2O8nQRnd7QRt0niLieBA7aIjDRq0icDvRuC0QVW7dQp0ziU7Q1xvfyx-Nw0JTLTs4rt9ACIiCiCCG2g-WR0hf3UXxLLCdoStLfdreh_yIY87k26hRIPZBA==</pre>

python314Packages.starlette-admin
<pre>tests/test_i18n.py::test_date_formats
  /nix/store/y1688qhjkl8c2mmxk3k3y0yvv1d4xawd-python3.14-arrow-1.3.0/lib/python3.14/site-packages/arrow/arrow.py:1150: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    utc = dt_datetime.utcnow().replace(tzinfo=dateutil_tz.tzutc())
tests/sqla/test_sqlmodel.py::test_create
tests/sqla/test_sqlmodel.py::test_create_validation_error
tests/sqla/test_sqlmodel.py::test_edit
tests/sqla/test_sqlmodel.py::test_edit_validation_error
tests/sqla/test_sqlmodel.py::test_create_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_edit_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_create_with_has_many_relationships
  /build/source/starlette_admin/contrib/sqlmodel/view.py:31: PydanticDeprecatedSince20: The `validate` method is deprecated; use `model_validate` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    self.model.validate(
tests/sqla/test_sync_engine.py: 71 warnings
  /nix/store/467i2fcr8qk3fkcf4pbd7d4wd7a4flwp-python3.14-sqlalchemy-file-0.6.0/lib/python3.14/site-packages/sqlalchemy_file/file.py:124: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self[&quot;uploaded_at&quot;] = datetime.utcnow().isoformat()
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_converters.py::test_not_supported_annotation - AssertionError: Regex pattern did not match.
=========== 1 failed, 186 passed, 3 skipped, 122 warnings in 11.03s ============
[nixbuild.net] Build 5564133 finished in 22 seconds with status &#x27;build_failed&#x27;. Max memory usage was 0.8 of 7.0 GB. Average CPU utilization was 42% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/5564133?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYggf2K1wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEOXN0wISJAgAEiBkzXUl1ywmGARrSWKubdB8X8MAODfIBX8TUicGn8vWgBpANOZkV89IxtFbicRDjFQMrQfWzLXZkuXRZAgw4EIm6-jpTt9VnUSVhfl-s5eaw_crm9fVQ8hHGu0xVd2PZNHoCCIiCiBjdkXc_G1eGGIulH9lq2xNvaEVfq-QKj3jNGuwBbx22w==</pre>
