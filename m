From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: several fixes
Date: Fri, 02 Jan 2026 02:23:34 +0000
Message-ID: <475389.c3704344743@nixpkgs.nixlore.dev>
In-Reply-To: <475389@nixpkgs.nixlore.dev>
References: <475389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475389#issuecomment-3704344743
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475389`
Commit: `e47acf992e830556598dd4ca10aec10cbb78a46d`

---
### `x86_64-linux`

  :x: 44 packages failed to build:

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

  :white_check_mark: 205 packages built:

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
- python314Packages.gradio
- python314Packages.gradio.dist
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

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/hash.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/vector_downward.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/vector.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/flatbuffer_builder.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/flexbuffers.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/flatbuffers-config.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/BuildFlatBuffers.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/flatbuffers-config-version.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/bin/flatc
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/FlatcTargets-noconfig.cmake
[ 69%] Completed &#x27;flatbuffers_ep&#x27;
[ 69%] Built target flatbuffers_ep
[ 69%] Linking CXX static library libeigen_blas.a
[ 69%] Built target eigen_blas
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/l49d16mmf8q7fjjpyb5fm9kk7shilhnn-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.starlette-admin
<pre>    utc = dt_datetime.utcnow().replace(tzinfo=dateutil_tz.tzutc())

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
============ 1 failed, 186 passed, 3 skipped, 122 warnings in 4.40s ============</pre>
