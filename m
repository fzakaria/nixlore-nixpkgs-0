From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: 2.44.0 -> 2.48.0
Date: Fri, 09 Jan 2026 12:39:26 +0000
Message-ID: <477712.c3728749249@nixpkgs.nixlore.dev>
In-Reply-To: <477712@nixpkgs.nixlore.dev>
References: <477712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477712#issuecomment-3728749249
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477712`
Commit: `0b021e9786b6eba2e6e964b67cadd62dcbb029b4`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 37 packages failed to build:

- cura
- mozphab
- mozphab.dist
- python313Packages.django-modelsearch
- python313Packages.django-modelsearch.dist
- python313Packages.django-tasks
- python313Packages.django-tasks.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist
- python313Packages.wagtail.dist
- python314Packages.django-modelsearch
- python314Packages.django-modelsearch.dist
- python314Packages.django-rq
- python314Packages.django-rq.dist
- python314Packages.django-tasks
- python314Packages.django-tasks.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-factories.dist
- python314Packages.wagtail-localize
- python314Packages.wagtail-localize.dist
- python314Packages.wagtail-modeladmin
- python314Packages.wagtail-modeladmin.dist
- python314Packages.wagtail.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- skytemple
- skytemple.dist

  :white_check_mark: 240 packages built:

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
- gns3-gui (gns3Packages.guiPreview, gns3Packages.guiStable)
- gns3-gui.dist (gns3Packages.guiPreview.dist, gns3Packages.guiStable.dist)
- gns3-server (gns3Packages.serverPreview, gns3Packages.serverStable)
- gns3-server.dist (gns3Packages.serverPreview.dist, gns3Packages.serverStable.dist)
- home-assistant-component-tests.sentry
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
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.comet-ml
- python313Packages.comet-ml.dist
- python313Packages.cometx
- python313Packages.cometx.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.django-rq
- python313Packages.django-rq.dist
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
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python314Packages.comet-ml
- python314Packages.comet-ml.dist
- python314Packages.cometx
- python314Packages.cometx.dist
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
- swh
- tts
- tts.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

python313Packages.django-tasks
<pre>                remaining = self._remaining_time(endtime)
                if remaining &lt;= 0:
&gt;                   raise TimeoutExpired(self.args, timeout)
E                   subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;manage&#x27;, &#x27;db_worker&#x27;, &#x27;--verbosity&#x27;, &#x27;3&#x27;, &#x27;--no-startup-delay&#x27;, &#x27;--worker-id&#x27;, &#x27;wcQng4wJMzyJmtaglpjMD29xMpBIoBJf&#x27;, &#x27;--batch&#x27;]&#x27; timed out after 2 seconds

/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/subprocess.py:2077: TimeoutExpired
=============================== warnings summary ===============================
tests/tests/test_database_backend.py::DatabaseBackendTestCase::test_async_get_missing_result
  /build/source/django_tasks/backends/database/migrations/0005_alter_dbtaskresult_priority_and_more.py:19: RemovedInDjango60Warning: CheckConstraint.check is deprecated in favor of `.condition`.
    constraint=models.CheckConstraint(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/tests/test_database_backend.py::DatabaseWorkerProcessTestCase::test_interrupt_no_tasks - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/qzc04a3npl70cyyy6flnnrb2ig...
FAILED tests/tests/test_database_backend.py::DatabaseWorkerProcessTestCase::test_interrupt_signals - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/qzc04a3npl70cyyy6flnnrb2ig...
FAILED tests/tests/test_database_backend.py::DatabaseWorkerProcessTestCase::test_keyboard_interrupt_task - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/qzc04a3npl70cyyy6flnnrb2ig...
FAILED tests/tests/test_database_backend.py::DatabaseWorkerProcessTestCase::test_kill - AssertionError: ResultStatus.READY != ResultStatus.RUNNING
FAILED tests/tests/test_database_backend.py::DatabaseWorkerProcessTestCase::test_repeat_ctrl_c - AssertionError: ResultStatus.READY != ResultStatus.RUNNING
FAILED tests/tests/test_database_backend.py::DatabaseWorkerProcessTestCase::test_system_exit_task - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/qzc04a3npl70cyyy6flnnrb2ig...
= 6 failed, 194 passed, 6 skipped, 5 deselected, 1 warning in 72.58s (0:01:12) =</pre>

python313Packages.executorch
<pre>-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/flatbuffer_builder.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/base.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/table.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/util.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/struct.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/string.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/reflection_generated.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/flatbuffers-config.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/BuildFlatBuffers.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/flatbuffers-config-version.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/bin/flatc
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/FlatcTargets-noconfig.cmake
[  3%] Completed &#x27;flatbuffers_ep&#x27;
[  3%] Built target flatbuffers_ep
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/l49d16mmf8q7fjjpyb5fm9kk7shilhnn-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.wandb
<pre>Setting COVERAGE_FILE to /build/source/.coverage
=============================== warnings summary ===============================
../../nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2249: 17 warnings
  /nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2249: UnsupportedFieldAttributeWarning: The &#x27;repr&#x27; attribute with value False was provided to the `Field()` function, which has no effect in the context it was used. &#x27;repr&#x27; is field-specific metadata, and can only be attached to a model field using `Annotated` metadata or by assignment. This may have happened because an `Annotated` type alias using the `type` statement was used, or if the `Field()` function was attached to a single member of a union type.
    warnings.warn(

../../nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2249: 17 warnings
  /nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2249: UnsupportedFieldAttributeWarning: The &#x27;frozen&#x27; attribute with value True was provided to the `Field()` function, which has no effect in the context it was used. &#x27;frozen&#x27; is field-specific metadata, and can only be attached to a model field using `Annotated` metadata or by assignment. This may have happened because an `Annotated` type alias using the `type` statement was used, or if the `Field()` function was attached to a single member of a union type.
    warnings.warn(

tests/unit_tests/test_wandb_settings_old.py::test__global_path_env_var_exists_and_is_writable
  /build/source/tests/unit_tests/test_wandb_settings_old.py:33: PytestWarning: Value of environment variable WANDB_CONFIG_DIR type should be str, but got PosixPath(&#x27;/build/pytest-of-nixbld/pytest-0/popen-gw0/test__global_path_env_var_exis0/config&#x27;) (type: PosixPath); converted to str implicitly
    monkeypatch.setenv(&quot;WANDB_CONFIG_DIR&quot;, config_dir)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_torch.py::test_watch_parameters_torch_jit[parameters] - AttributeError: &#x27;Linear&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
FAILED tests/unit_tests/test_torch.py::test_watch_parameters_torch_jit[all] - AttributeError: &#x27;Linear&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
FAILED tests/unit_tests/test_torch.py::test_watch_graph_torch_jit - AttributeError: &#x27;Net&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
= 3 failed, 1832 passed, 142 skipped, 3 xfailed, 5 xpassed, 35 warnings in 726.20s (0:12:06) =</pre>
