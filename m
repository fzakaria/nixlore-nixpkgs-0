From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] python3Packages.marshmallow: 3.26.1 -> 3.26.2
Date: Thu, 01 Jan 2026 04:25:47 +0000
Message-ID: <475788.c3703250083@nixpkgs.nixlore.dev>
In-Reply-To: <475788@nixpkgs.nixlore.dev>
References: <475788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475788#issuecomment-3703250083
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475788`
Commit: `20e28a3dcf29772e719b7f0a0c5c0b9770083bb8`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist

  :x: 22 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist
- home-assistant-component-tests.permobil
- immich-machine-learning
- immich-machine-learning.dist
- lektor
- lektor.dist
- open-webui
- open-webui.dist
- python313Packages.aiocache
- python313Packages.aiocache.dist
- python313Packages.mypermobil
- python313Packages.mypermobil.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- swh
- wapiti
- wapiti.dist

  :white_check_mark: 519 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- ansible-doctor
- ansible-doctor.dist
- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- audiness
- audiness.dist
- aws-gate
- aws-gate.dist
- devenv
- esphome
- esphome.dist
- flashfocus
- flashfocus.dist
- ggshield
- ggshield.dist
- home-assistant-component-tests.ista_ecotrend
- home-assistant-component-tests.renault
- home-assistant-component-tests.sia
- home-assistant-component-tests.simplefin
- home-assistant-component-tests.weatherflow_cloud
- home-assistant-custom-components.home_connect_alt
- json-schema-for-humans (python313Packages.json-schema-for-humans)
- json-schema-for-humans.dist (python313Packages.json-schema-for-humans.dist)
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- localstack
- localstack.dist
- mlflow-server
- mlflow-server.dist
- newelle
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- pentestgpt
- pentestgpt.dist
- platformio (platformio-chrootenv)
- platformio-core
- platformio-core.dist
- platformio-core.udev
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- python312Packages.aiocache
- python312Packages.aiocache.dist
- python312Packages.aiohttp-apispec
- python312Packages.aiohttp-apispec.dist
- python312Packages.apispec
- python312Packages.apispec-webframeworks
- python312Packages.apispec-webframeworks.dist
- python312Packages.apispec.dist
- python312Packages.cornice
- python312Packages.cornice.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.dataclasses-json
- python312Packages.dataclasses-json.dist
- python312Packages.dataprep-ml
- python312Packages.dataprep-ml.dist
- python312Packages.deal
- python312Packages.deal.dist
- python312Packages.deezer-python
- python312Packages.deezer-python.dist
- python312Packages.environs
- python312Packages.environs.dist
- python312Packages.faraday-agent-parameters-types
- python312Packages.faraday-agent-parameters-types.dist
- python312Packages.flask-marshmallow
- python312Packages.flask-marshmallow.dist
- python312Packages.gradient
- python312Packages.gradient.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.home-connect-async
- python312Packages.home-connect-async.dist
- python312Packages.icontract
- python312Packages.icontract.dist
- python312Packages.json-schema-for-humans
- python312Packages.json-schema-for-humans.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-classic
- python312Packages.langchain-classic.dist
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
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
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
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.langgraph.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-milvus
- python312Packages.llama-index-vector-stores-milvus.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.marshmallow
- python312Packages.marshmallow-dataclass
- python312Packages.marshmallow-dataclass.dist
- python312Packages.marshmallow-oneofschema
- python312Packages.marshmallow-oneofschema.dist
- python312Packages.marshmallow-polyfield
- python312Packages.marshmallow-polyfield.dist
- python312Packages.marshmallow-sqlalchemy
- python312Packages.marshmallow-sqlalchemy.dist
- python312Packages.marshmallow.dist
- python312Packages.meteoswiss-async
- python312Packages.meteoswiss-async.dist
- python312Packages.mindsdb-evaluator
- python312Packages.mindsdb-evaluator.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.mypermobil
- python312Packages.mypermobil.dist
- python312Packages.netapp-ontap
- python312Packages.netapp-ontap.dist
- python312Packages.pyecotrend-ista
- python312Packages.pyecotrend-ista.dist
- python312Packages.pygitguardian
- python312Packages.pygitguardian.dist
- python312Packages.pygltflib
- python312Packages.pygltflib.dist
- python312Packages.pyipv8
- python312Packages.pyipv8.dist
- python312Packages.pylddwrap
- python312Packages.pylddwrap.dist
- python312Packages.pysiaalarm
- python312Packages.pysiaalarm.dist
- python312Packages.pytenable
- python312Packages.pytenable.dist
- python312Packages.python-youtube
- python312Packages.python-youtube.dist
- python312Packages.renault-api
- python312Packages.renault-api.dist
- python312Packages.roadrecon
- python312Packages.roadrecon.dist
- python312Packages.safety
- python312Packages.safety.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.simplefin4py
- python312Packages.simplefin4py.dist
- python312Packages.solaredge-local
- python312Packages.solaredge-local.dist
- python312Packages.spyse-python
- python312Packages.spyse-python.dist
- python312Packages.swh-auth
- python312Packages.swh-auth.dist
- python312Packages.swh-scanner
- python312Packages.swh-scanner.dist
- python312Packages.swh-web-client
- python312Packages.swh-web-client.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python312Packages.type-infer
- python312Packages.type-infer.dist
- python312Packages.unstructured
- python312Packages.unstructured.dist
- python312Packages.uplink
- python312Packages.uplink-protobuf
- python312Packages.uplink-protobuf.dist
- python312Packages.uplink.dist
- python312Packages.vaa
- python312Packages.vaa.dist
- python312Packages.weatherflow4py
- python312Packages.weatherflow4py.dist
- python312Packages.webargs
- python312Packages.webargs.dist
- python313Packages.aiohttp-apispec
- python313Packages.aiohttp-apispec.dist
- python313Packages.apispec
- python313Packages.apispec-webframeworks
- python313Packages.apispec-webframeworks.dist
- python313Packages.apispec.dist
- python313Packages.cornice
- python313Packages.cornice.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.dataclasses-json
- python313Packages.dataclasses-json.dist
- python313Packages.dataprep-ml
- python313Packages.dataprep-ml.dist
- python313Packages.deal
- python313Packages.deal.dist
- python313Packages.deezer-python
- python313Packages.deezer-python.dist
- python313Packages.environs
- python313Packages.environs.dist
- python313Packages.faraday-agent-parameters-types
- python313Packages.faraday-agent-parameters-types.dist
- python313Packages.flask-marshmallow
- python313Packages.flask-marshmallow.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.home-connect-async
- python313Packages.home-connect-async.dist
- python313Packages.icontract
- python313Packages.icontract.dist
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
- python313Packages.marshmallow
- python313Packages.marshmallow-dataclass
- python313Packages.marshmallow-dataclass.dist
- python313Packages.marshmallow-oneofschema
- python313Packages.marshmallow-oneofschema.dist
- python313Packages.marshmallow-polyfield
- python313Packages.marshmallow-polyfield.dist
- python313Packages.marshmallow-sqlalchemy
- python313Packages.marshmallow-sqlalchemy.dist
- python313Packages.marshmallow.dist
- python313Packages.meteoswiss-async
- python313Packages.meteoswiss-async.dist
- python313Packages.mindsdb-evaluator
- python313Packages.mindsdb-evaluator.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.netapp-ontap
- python313Packages.netapp-ontap.dist
- python313Packages.pyecotrend-ista
- python313Packages.pyecotrend-ista.dist
- python313Packages.pygitguardian
- python313Packages.pygitguardian.dist
- python313Packages.pygltflib
- python313Packages.pygltflib.dist
- python313Packages.pyipv8
- python313Packages.pyipv8.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- python313Packages.pysiaalarm
- python313Packages.pysiaalarm.dist
- python313Packages.pytenable
- python313Packages.pytenable.dist
- python313Packages.python-youtube
- python313Packages.python-youtube.dist
- python313Packages.renault-api
- python313Packages.renault-api.dist
- python313Packages.roadrecon
- python313Packages.roadrecon.dist
- safety-cli (python313Packages.safety)
- safety-cli.dist (python313Packages.safety.dist)
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.simplefin4py
- python313Packages.simplefin4py.dist
- python313Packages.solaredge-local
- python313Packages.solaredge-local.dist
- python313Packages.spyse-python
- python313Packages.spyse-python.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.type-infer
- python313Packages.type-infer.dist
- python313Packages.unstructured
- python313Packages.unstructured.dist
- python313Packages.uplink
- python313Packages.uplink-protobuf
- python313Packages.uplink-protobuf.dist
- python313Packages.uplink.dist
- python313Packages.vaa
- python313Packages.vaa.dist
- python313Packages.weatherflow4py
- python313Packages.weatherflow4py.dist
- python313Packages.webargs
- python313Packages.webargs.dist
- tribler
- tribler.dist
- unstructured-api

---

Error logs: `x86_64-linux`

faraday-agent-dispatcher
<pre>adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/licenses/AUTHORS.rst&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/licenses/COPYING&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/METADATA&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/WHEEL&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/entry_points.txt&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/top_level.txt&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/faraday_agent_dispatcher-3.4.2...OK
Repacking wheel as ./faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
  - python-owasp-zap-v2-4 not installed</pre>

lektor
<pre>tests/test_cli.py::test_build
  &lt;frozen posixpath&gt;:82: ResourceWarning: unclosed database in &lt;sqlite3.Connection object at 0x7ffff211e110&gt;
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/test_cli.py::test_build
  &lt;frozen posixpath&gt;:82: ResourceWarning: unclosed database in &lt;sqlite3.Connection object at 0x7ffff211e200&gt;
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_devcli.py::test_new_theme_varying_names[Lektor New Theme-lektor-theme-new] - assert 1 == 0
FAILED tests/test_devcli.py::test_new_theme_varying_names[Lektor Theme-lektor-theme-theme] - assert 1 == 0
FAILED tests/test_devcli.py::test_new_theme_varying_names[New Theme-lektor-theme-new] - assert 1 == 0
FAILED tests/test_devcli.py::test_new_theme_varying_names[New-lektor-theme-new] - assert 1 == 0
FAILED tests/test_devcli.py::test_new_theme_varying_names[Theme-lektor-theme-theme] - assert 1 == 0
FAILED tests/test_devcli.py::test_new_theme_varying_names[Lektor-lektor-theme-lektor] - assert 1 == 0
FAILED tests/test_devcli.py::test_new_theme_varying_names[Lektor Theme New-lektor-theme-new] - assert 1 == 0
= 7 failed, 1620 passed, 42 skipped, 3 deselected, 4 xfailed, 164 warnings in 42.66s =</pre>

python313Packages.aiocache
<pre>_______ TestOptimisticLock.test_check_and_set_with_int_ttl[redis_cache] ________

self = &lt;tests.acceptance.test_lock.TestOptimisticLock object at 0x7ffff555c950&gt;
cache = RedisCache (127.0.0.1:6379)
lock = &lt;aiocache.lock.OptimisticLock object at 0x7ffff4ec7350&gt;

    async def test_check_and_set_with_int_ttl(self, cache, lock):
        await cache.set(Keys.KEY, &quot;previous_value&quot;)
        async with lock as locked:
            await locked.cas(&quot;value&quot;, ttl=1)

        await asyncio.sleep(1)
&gt;       assert await cache.get(Keys.KEY) is None
E       AssertionError: assert &#x27;value&#x27; is None

tests/acceptance/test_lock.py:237: AssertionError
=========================== short test summary info ============================
FAILED tests/acceptance/test_lock.py::TestOptimisticLock::test_check_and_set_with_int_ttl[redis_cache] - AssertionError: assert &#x27;value&#x27; is None
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
================ 1 failed, 178 passed, 16 deselected in 23.28s =================</pre>
