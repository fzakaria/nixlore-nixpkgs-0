From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiosqlite: 0.21.0 -> 0.22.1
Date: Tue, 10 Mar 2026 13:53:22 +0000
Message-ID: <497337.c4031547699@nixpkgs.nixlore.dev>
In-Reply-To: <497337@nixpkgs.nixlore.dev>
References: <497337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497337#issuecomment-4031547699
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497337`
Commit: `0fa6799f55cf90f0767f1b845b7d0adfd5e40ee4`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- maubot
- maubot.dist
- mautrix-googlechat
- mautrix-googlechat.dist
- mautrix-telegram
- mautrix-telegram.dist
- netbox_4_2
- netbox_4_3
- python313Packages.maubot
- python313Packages.maubot.dist
- python314Packages.maubot
- python314Packages.maubot.dist

  :x: 59 packages failed to build:

- apache-airflow
- apache-airflow.dist
- canaille
- canaille.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- home-assistant-custom-components.xiaomi_gateway3
- matrix-zulip-bridge
- matrix-zulip-bridge.dist
- python313Packages.bellows
- python313Packages.bellows.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.universal-silabs-flasher
- python313Packages.universal-silabs-flasher.dist
- python313Packages.zha
- python313Packages.zha-quirks
- python313Packages.zha-quirks.dist
- python313Packages.zha.dist
- python313Packages.zigpy
- python313Packages.zigpy-cc
- python313Packages.zigpy-cc.dist
- python313Packages.zigpy-deconz
- python313Packages.zigpy-deconz.dist
- python313Packages.zigpy-xbee
- python313Packages.zigpy-xbee.dist
- python313Packages.zigpy-zboss
- python313Packages.zigpy-zboss.dist
- python313Packages.zigpy-zigate
- python313Packages.zigpy-zigate.dist
- python313Packages.zigpy-znp
- python313Packages.zigpy-znp.dist
- python313Packages.zigpy.dist
- python314Packages.asyncua
- python314Packages.asyncua.dist
- python314Packages.opcua-widgets
- python314Packages.opcua-widgets.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- spoolman
- spoolman.dist
- tests.home-assistant-component-tests.hassio
- tests.home-assistant-component-tests.homeassistant_connect_zbt2
- tests.home-assistant-component-tests.homeassistant_green
- tests.home-assistant-component-tests.homeassistant_hardware
- tests.home-assistant-component-tests.homeassistant_sky_connect
- tests.home-assistant-component-tests.homeassistant_yellow
- tests.home-assistant-component-tests.otbr
- tests.home-assistant-component-tests.zha
- zigpy-cli
- zigpy-cli.dist

  :white_check_mark: 340 packages built:

- activitywatch
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aw-notify
- aw-notify.dist
- aw-watcher-afk
- aw-watcher-afk.dist
- aw-watcher-window
- aw-watcher-window.dist
- gallia
- gallia.dist
- heisenbridge
- heisenbridge.dist
- home-assistant-custom-components.mypyllant
- instawow
- instawow.dist
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- litestar (python313Packages.litestar)
- litestar.dist (python313Packages.litestar.dist)
- mlflow-server
- mlflow-server.dist
- music-assistant
- music-assistant.dist
- nemorosa
- nemorosa.dist
- netbox (netbox_4_4)
- netexec
- netexec.dist
- newelle
- ntfy
- ntfy.dist
- opcua-client-gui
- opcua-client-gui.dist
- open-webui
- open-webui.dist
- openllm
- openllm.dist
- oterm
- oterm.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- prowler
- prowler.dist
- python313Packages.a2a-sdk
- python313Packages.a2a-sdk.dist
- python313Packages.aiohttp-client-cache
- python313Packages.aiohttp-client-cache.dist
- python313Packages.aiosqlite
- python313Packages.aiosqlite.dist
- python313Packages.asyncua
- python313Packages.asyncua.dist
- python313Packages.aw-client
- python313Packages.aw-client.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.cross-web
- python313Packages.cross-web.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.flask-alembic
- python313Packages.flask-alembic.dist
- python313Packages.flask-security
- python313Packages.flask-security.dist
- python313Packages.flask-sqlalchemy-lite
- python313Packages.flask-sqlalchemy-lite.dist
- python313Packages.fnllm
- python313Packages.fnllm.dist
- python313Packages.hydrogram
- python313Packages.hydrogram.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.mautrix (python313Packages.mautrix-appservice)
- python313Packages.mautrix.dist (python313Packages.mautrix-appservice.dist)
- python313Packages.mayim
- python313Packages.mayim.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.opcua-widgets
- python313Packages.opcua-widgets.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.persist-queue
- python313Packages.persist-queue.dist
- python313Packages.piccolo
- python313Packages.piccolo.dist
- python313Packages.polyfactory
- python313Packages.polyfactory.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist
- python313Packages.slack-sdk
- python313Packages.slack-sdk.dist
- python313Packages.sqlalchemy-mixins
- python313Packages.sqlalchemy-mixins.dist
- python313Packages.starlette-admin
- python313Packages.starlette-admin.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.twscrape
- python313Packages.twscrape.dist
- python313Packages.uiprotect
- python313Packages.uiprotect.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- python314Packages.a2a-sdk
- python314Packages.a2a-sdk.dist
- python314Packages.aiosqlite
- python314Packages.aiosqlite.dist
- python314Packages.aw-client
- python314Packages.aw-client.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.flask-alembic
- python314Packages.flask-alembic.dist
- python314Packages.flask-security
- python314Packages.flask-security.dist
- python314Packages.flask-sqlalchemy-lite
- python314Packages.flask-sqlalchemy-lite.dist
- python314Packages.fnllm
- python314Packages.fnllm.dist
- python314Packages.hydrogram
- python314Packages.hydrogram.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-checkpoint-sqlite.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.langgraph.dist
- python314Packages.litestar
- python314Packages.litestar.dist
- python314Packages.mautrix (python314Packages.mautrix-appservice)
- python314Packages.mautrix.dist (python314Packages.mautrix-appservice.dist)
- python314Packages.mayim
- python314Packages.mayim.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.oslo-db
- python314Packages.oslo-db.dist
- python314Packages.persist-queue
- python314Packages.persist-queue.dist
- python314Packages.piccolo
- python314Packages.piccolo.dist
- python314Packages.polyfactory
- python314Packages.polyfactory.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.sqlalchemy-mixins
- python314Packages.sqlalchemy-mixins.dist
- python314Packages.starlette-admin
- python314Packages.starlette-admin.dist
- python314Packages.twscrape
- python314Packages.twscrape.dist
- python314Packages.uiprotect
- python314Packages.uiprotect.dist
- python314Packages.weaviate-client
- python314Packages.weaviate-client.dist
- tests.home-assistant-component-tests.slack
- tests.home-assistant-component-tests.unifiprotect
- theharvester
- theharvester.dist
- unifi-protect-backup
- unifi-protect-backup.dist
- wapiti
- wapiti.dist
- witnessme
- witnessme.dist

---

Error logs: `x86_64-linux`

crewai
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built crewai-1.10.0-py3-none-any.whl
Finished creating a wheel...
/build/source/lib/crewai/dist /build/source/lib/crewai
Unpacking to: unpacked/crewai-1.10.0...OK
Repacking wheel as ./crewai-1.10.0-py3-none-any.whl...OK
/build/source/lib/crewai
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for crewai-1.10.0-py3-none-any.whl
  - aiosqlite~=0.21.0 not satisfied by version 0.22.1</pre>

matrix-zulip-bridge
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built matrixzulipbridge-0.4.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/matrixzulipbridge-0.4.1...OK
Repacking wheel as ./matrixzulipbridge-0.4.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for matrixzulipbridge-0.4.1-py3-none-any.whl
  - mautrix&lt;0.21,&gt;=0.20 not satisfied by version 0.21.0</pre>

python313Packages.executorch
<pre>[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p4-scalar-u16.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-transposev/xx-transposev-1x1-scalar-memcpy.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-64.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-2048.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-4.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-8.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-16.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-32.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-2048.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-64.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/vlog.c.o
[ 97%] Linking C static library libxnnpack-microkernels-prod.a
[ 97%] Built target xnnpack-microkernels-prod
[ 97%] Linking CXX static library liboptimized_portable_kernels.a
[ 97%] Built target optimized_portable_kernels
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/csry57ibd85gpfl0w73kgpakyjc4i23p-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.reflex
<pre>tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:382: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    and hasattr(cls.__fields__[field_name], &quot;annotation&quot;)

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:383: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    and not isinstance(cls.__fields__[field_name].annotation, (str, ForwardRef))

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:385: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    return cls.__fields__[field_name].annotation

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /build/source/reflex/state.py:1917: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    if key in hinted_args.__fields__

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token edd50f90-6...
=== 1 failed, 3509 passed, 17 skipped, 31 deselected, 75 warnings in 31.35s ====</pre>

python313Packages.zigpy
<pre>adding &#x27;zigpy/zcl/clusters/smartenergy.py&#x27;
adding &#x27;zigpy/zdo/__init__.py&#x27;
adding &#x27;zigpy/zdo/types.py&#x27;
adding &#x27;zigpy/zgp/__init__.py&#x27;
adding &#x27;zigpy/zgp/types.py&#x27;
adding &#x27;zigpy-0.92.0.dist-info/licenses/COPYING&#x27;
adding &#x27;zigpy-0.92.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;zigpy-0.92.0.dist-info/METADATA&#x27;
adding &#x27;zigpy-0.92.0.dist-info/WHEEL&#x27;
adding &#x27;zigpy-0.92.0.dist-info/top_level.txt&#x27;
adding &#x27;zigpy-0.92.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built zigpy-0.92.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for zigpy-0.92.0-py3-none-any.whl
  - aiosqlite&lt;0.22.0,&gt;=0.20.0 not satisfied by version 0.22.1</pre>

python314Packages.asyncua
<pre>ERROR tests/test_xml.py::test_xml_nodeid[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_ext_obj[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_ext_obj_array[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_enum[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_enumvalues[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_enum_fields[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_custom_uint32[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_var_nillable[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_byte[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_union[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_struct_fields[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_struct_optional[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_struct_with_value[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_struct_in_struct_with_value[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_basetype_alias[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_required_models_fail[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_required_models_pass[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_disable_xml_export_without_value[client] - TypeError: issubclass() arg 1 must be a class
ERROR tests/test_xml.py::test_xml_namespace_meta_add[client] - TypeError: issubclass() arg 1 must be a class
= 75 failed, 401 passed, 5 skipped, 1 deselected, 1465 warnings, 232 errors in 379.92s (0:06:19) =</pre>

python314Packages.reflex
<pre>  /build/source/reflex/utils/types.py:382: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    and hasattr(cls.__fields__[field_name], &quot;annotation&quot;)

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:383: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    and not isinstance(cls.__fields__[field_name].annotation, (str, ForwardRef))

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:385: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    return cls.__fields__[field_name].annotation

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /build/source/reflex/state.py:1917: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    if key in hinted_args.__fields__

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_expire_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token fd5a0d50-1...
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token 615a344b-e...
=== 2 failed, 3508 passed, 17 skipped, 31 deselected, 76 warnings in 30.14s ====</pre>

spoolman
<pre> - Adding tests_integration/tests/vendor/__init__.py -&gt; tests_integration/tests/vendor/__init__.py
 - Adding tests_integration/tests/vendor/test_add.py -&gt; tests_integration/tests/vendor/test_add.py
 - Adding tests_integration/tests/vendor/test_delete.py -&gt; tests_integration/tests/vendor/test_delete.py
 - Adding tests_integration/tests/vendor/test_find.py -&gt; tests_integration/tests/vendor/test_find.py
 - Adding tests_integration/tests/vendor/test_get.py -&gt; tests_integration/tests/vendor/test_get.py
 - Adding tests_integration/tests/vendor/test_update.py -&gt; tests_integration/tests/vendor/test_update.py
 - Adding spoolman-0.22.1.dist-info/RECORD -&gt; spoolman-0.22.1.dist-info/RECORD
Successfully built spoolman-0.22.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/spoolman-0.22.1...OK
Repacking wheel as ./spoolman-0.22.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spoolman-0.22.1-py3-none-any.whl
  - websockets~=15.0 not satisfied by version 16.0
  - hishel~=0.1 not satisfied by version 1.1.8</pre>
