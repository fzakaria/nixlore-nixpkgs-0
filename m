From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: 2.50.0 -> 2.53.0
Date: Mon, 02 Mar 2026 12:37:45 +0000
Message-ID: <494187.c3984150061@nixpkgs.nixlore.dev>
In-Reply-To: <494187@nixpkgs.nixlore.dev>
References: <494187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494187#issuecomment-3984150061
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494187`
Commit: `e84430a8f4f7820b12d8cd8d5e48bd46fbcad069`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3
- python313Packages.dalle-mini

  :x: 55 packages failed to build:

- cura
- mozphab
- mozphab.dist
- python313Packages.cometx
- python313Packages.cometx.dist
- python313Packages.django-modelsearch
- python313Packages.django-modelsearch.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.llama-index
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist
- python313Packages.wagtail.dist
- python314Packages.cometx
- python314Packages.cometx.dist
- python314Packages.django-modelsearch
- python314Packages.django-modelsearch.dist
- python314Packages.django-rq
- python314Packages.django-rq.dist
- python314Packages.django-tasks
- python314Packages.django-tasks.dist
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-factories.dist
- python314Packages.wagtail-localize
- python314Packages.wagtail-localize.dist
- python314Packages.wagtail-modeladmin
- python314Packages.wagtail-modeladmin.dist
- python314Packages.wagtail.dist
- skytemple
- skytemple.dist
- swh
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 232 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alerta-server
- alerta-server.dist
- alpaca
- authentik
- codecov-cli
- codecov-cli.dist
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
- glitchtip
- gns3-gui
- gns3-gui.dist
- gns3-server
- gns3-server.dist
- kdePackages.drkonqi
- kdePackages.drkonqi.debug
- kdePackages.drkonqi.dev
- kdePackages.drkonqi.devtools
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- ledfx
- ledfx.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
- moodle-dl
- moodle-dl.dist
- netbox (netbox_4_4)
- newelle
- notus-scanner (python313Packages.notus-scanner)
- notus-scanner.dist (python313Packages.notus-scanner.dist)
- octoprint
- octoprint.dist
- ospd-openvas
- ospd-openvas.dist
- peering-manager
- pretix
- pretix.dist
- proton-vpn-cli
- proton-vpn-cli.dist
- protonvpn-gui
- protonvpn-gui.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.comet-ml
- python313Packages.comet-ml.dist
- python313Packages.django-rq
- python313Packages.django-rq.dist
- python313Packages.django-tasks
- python313Packages.django-tasks.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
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
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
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
- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-api-core.dist
- python313Packages.proton-vpn-daemon
- python313Packages.proton-vpn-daemon.dist
- python313Packages.sentry-sdk
- python313Packages.sentry-sdk.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python314Packages.comet-ml
- python314Packages.comet-ml.dist
- python314Packages.gitingest
- python314Packages.gitingest.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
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
- python314Packages.notus-scanner
- python314Packages.notus-scanner.dist
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-api-core.dist
- python314Packages.proton-vpn-daemon
- python314Packages.proton-vpn-daemon.dist
- python314Packages.sentry-sdk
- python314Packages.sentry-sdk.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- tests.home-assistant-component-tests.sentry
- tts
- tts.dist

---

Error logs: `x86_64-linux`

python313Packages.cometx
<pre>adding &#x27;cometx/framework/comet/download_manager.py&#x27;
adding &#x27;cometx/tools/__init__.py&#x27;
adding &#x27;cometx/tools/dataset.py&#x27;
adding &#x27;cometx/tools/pointcloud.py&#x27;
adding &#x27;cometx-3.4.3.dist-info/licenses/LICENSE&#x27;
adding &#x27;cometx-3.4.3.dist-info/METADATA&#x27;
adding &#x27;cometx-3.4.3.dist-info/WHEEL&#x27;
adding &#x27;cometx-3.4.3.dist-info/entry_points.txt&#x27;
adding &#x27;cometx-3.4.3.dist-info/top_level.txt&#x27;
adding &#x27;cometx-3.4.3.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built cometx-3.4.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cometx-3.4.3-py3-none-any.whl
  - reportlab not installed
  - streamlit not installed
  - boto3 not installed</pre>

python313Packages.django-modelsearch
<pre>adding &#x27;modelsearch/tests/test_mysql_backend.py&#x27;
adding &#x27;modelsearch/tests/test_opensearch2_backend.py&#x27;
adding &#x27;modelsearch/tests/test_opensearch3_backend.py&#x27;
adding &#x27;modelsearch/tests/test_postgres_backend.py&#x27;
adding &#x27;modelsearch/tests/test_queries.py&#x27;
adding &#x27;modelsearch/tests/test_related_fields.py&#x27;
adding &#x27;modelsearch/tests/test_sqlite_backend.py&#x27;
adding &#x27;modelsearch-1.1.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;modelsearch-1.1.1.dist-info/METADATA&#x27;
adding &#x27;modelsearch-1.1.1.dist-info/WHEEL&#x27;
adding &#x27;modelsearch-1.1.1.dist-info/top_level.txt&#x27;
adding &#x27;modelsearch-1.1.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built modelsearch-1.1.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for modelsearch-1.1.1-py3-none-any.whl
  - django-tasks&lt;0.10,&gt;=0.7 not satisfied by version 0.11.0</pre>

python313Packages.executorch
<pre>[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-fill/xx-fill-sse2-u64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p16-sse2-u16.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p4-scalar-u16.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-transposev/xx-transposev-1x1-scalar-memcpy.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-2048.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-4.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-8.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-16.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-32.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/vlog.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-2048.c.o
[ 98%] Linking C static library libxnnpack-microkernels-prod.a
[ 98%] Built target xnnpack-microkernels-prod
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/csry57ibd85gpfl0w73kgpakyjc4i23p-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.llama-index-indices-managed-llama-cloud
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built llama_index_indices_managed_llama_cloud-0.9.4-py3-none-any.whl
Finished creating a wheel...
/build/llama_index_indices_managed_llama_cloud-0.9.4/dist /build/llama_index_indices_managed_llama_cloud-0.9.4
Unpacking to: unpacked/llama_index_indices_managed_llama_cloud-0.9.4...OK
Repacking wheel as ./llama_index_indices_managed_llama_cloud-0.9.4-py3-none-any.whl...OK
/build/llama_index_indices_managed_llama_cloud-0.9.4
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_indices_managed_llama_cloud-0.9.4-py3-none-any.whl
  - deprecated==1.2.18 not satisfied by version 1.3.1</pre>

python313Packages.llama-parse
<pre>unpacking source archive /nix/store/fqq615vl1vdl082i2imsnzscmgnvnpss-llama_parse-0.6.90.tar.gz
source root is llama_parse-0.6.90
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;llama_parse-0.6.90/pyproject.toml&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built llama_parse-0.6.90-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_parse-0.6.90-py3-none-any.whl
  - llama-cloud-services&gt;=0.6.90 not satisfied by version 0.6.79</pre>

python313Packages.swh-journal
<pre>        # Retrieve messages
        consumed_messages = consume_messages(consumer, kafka_prefix, expected_messages)

        releases = dict(consumed_messages[&quot;release&quot;])
&gt;       assert releases[removed_release_key] is None
E       AssertionError: assert {&#x27;author&#x27;: {&#x27;email&#x27;: b&#x27;&#x27;, &#x27;fullname&#x27;: b&#x27;foo&#x27;, &#x27;name&#x27;: b&#x27;foo&#x27;}, &#x27;date&#x27;: {&#x27;offset_bytes&#x27;: b&#x27;+0200&#x27;, &#x27;timestamp&#x27;: {&#x27;micro...&#x27;: 1234567890}}, &#x27;id&#x27;: b&#x27;\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08&#x27;, &#x27;message&#x27;: b&#x27;foo&#x27;, ...} is None

swh/journal/tests/test_kafka_writer.py:266: AssertionError
---------------------------- Captured stderr setup -----------------------------
%5|1772452680.665|MOCK|rdkafka#producer-104| [thrd:app]: Mock cluster enabled: original bootstrap.servers and security.protocol ignored and replaced with 127.0.0.1:36905
=============================== warnings summary ===============================
../../nix/store/lkl47vib5c59aimgz9f8ryqnpl8i8bqb-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428
  /nix/store/lkl47vib5c59aimgz9f8ryqnpl8i8bqb-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: asyncio_mode

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED swh/journal/tests/test_kafka_writer.py::test_kafka_writer_delete - AssertionError: assert {&#x27;author&#x27;: {&#x27;email&#x27;: b&#x27;&#x27;, &#x27;fullname&#x27;: b&#x27;foo&#x27;, &#x27;name&#x27;: b&#x27;foo&#x27;}, &#x27;date&#x27;: {&#x27;offset_bytes&#x27;: b&#x27;+0200&#x27;, &#x27;timestamp&#x27;: {&#x27;micro...&#x27;: 1234567890}}, &#x27;id&#x27;: b&#x27;\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08&#x27;, &#x27;message&#x27;: b&#x27;foo&#x27;, ...} is None
============= 1 failed, 60 passed, 1 warning in 228.05s (0:03:48) ==============</pre>
