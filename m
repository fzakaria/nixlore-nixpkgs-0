From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: 2.58.0 -> 2.59.0
Date: Mon, 04 May 2026 23:05:25 +0000
Message-ID: <516652.c4375160570@nixpkgs.nixlore.dev>
In-Reply-To: <516652@nixpkgs.nixlore.dev>
References: <516652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516652#issuecomment-4375160570
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516652`
Commit: `0f2c41b37b6b8e6917b11ce1c2da2677f39aeebe`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 20 packages failed to build:

- authentik
- canaille
- canaille.dist
- cura
- gns3-server
- gns3-server.dist
- mozphab
- mozphab.dist
- python313Packages.cometx
- python313Packages.cometx.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python314Packages.cometx
- python314Packages.cometx.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- swh
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 250 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alerta-server
- alerta-server.dist
- alpaca
- codecov-cli
- codecov-cli.dist
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
- glitchtip
- gns3-gui
- gns3-gui.dist
- inventree
- inventree.dist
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
- netbox (netbox_4_5)
- newelle
- notus-scanner (python313Packages.notus-scanner)
- notus-scanner.dist (python313Packages.notus-scanner.dist)
- octoprint
- octoprint.dist
- ospd-openvas
- ospd-openvas.dist
- pretix
- pretix.dist
- proton-vpn
- proton-vpn-cli
- proton-vpn-cli.dist
- proton-vpn.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.comet-ml
- python313Packages.comet-ml.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-cloud
- python313Packages.llama-cloud.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-google-genai.dist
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
- python313Packages.llama-index.dist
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
- python314Packages.swh-auth
- python314Packages.swh-auth.dist
- python314Packages.swh-core
- python314Packages.swh-core.dist
- python314Packages.swh-export
- python314Packages.swh-export.dist
- python314Packages.swh-journal
- python314Packages.swh-journal.dist
- python314Packages.swh-objstorage
- python314Packages.swh-objstorage.dist
- python314Packages.swh-scanner
- python314Packages.swh-scanner.dist
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- skytemple
- skytemple.dist
- tests.home-assistant-components.sentry
- tts
- tts.dist

---

Error logs: `x86_64-linux`

canaille
<pre>FAILED tests/oidc/test_errors.py::test_missing_client_id[ldap] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_uri_fragments[memory] - assert {&#x27;error&#x27;: &#x27;in...direct_uris&#x27;&quot;} == {&#x27;error&#x27;: &#x27;in...direct_uris&#x27;&quot;}
FAILED tests/oidc/test_errors.py::test_missing_client_id[memory] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_bad_flows.py::test_incomplete_requests[ldap] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_errors.py::test_missing_client_id[sql:postgresql] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_uri_fragments[sql:postgresql] - assert {&#x27;error&#x27;: &#x27;in...direct_uris&#x27;&quot;} == {&#x27;error&#x27;: &#x27;in...direct_uris&#x27;&quot;}
FAILED tests/oidc/test_bad_flows.py::test_incomplete_requests[memory] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_errors.py::test_invalid_client[ldap] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_errors.py::test_missing_client_id[sql:sqlite] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_errors.py::test_invalid_client[memory] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_uri_fragments[sql:sqlite] - assert {&#x27;error&#x27;: &#x27;in...direct_uris&#x27;&quot;} == {&#x27;error&#x27;: &#x27;in...direct_uris&#x27;&quot;}
FAILED tests/oidc/test_errors.py::test_invalid_client[sql:postgresql] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_jwt_client_authentication.py::test_same_jti_twice[sql:postgresql] - assert {&#x27;error&#x27;: &#x27;in...used before.&#x27;} == {&#x27;error&#x27;: &#x27;in... claim &#x27;jti&#x27;&quot;}
FAILED tests/oidc/test_errors.py::test_invalid_client[sql:sqlite] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_jwks[ldap] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 201)
FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_jwks[memory] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 201)
FAILED tests/oidc/test_jwt_client_authentication.py::test_same_jti_twice[sql:sqlite] - assert {&#x27;error&#x27;: &#x27;in...used before.&#x27;} == {&#x27;error&#x27;: &#x27;in... claim &#x27;jti&#x27;&quot;}
FAILED tests/oidc/test_jwt_client_authentication.py::test_same_jti_twice[ldap] - assert {&#x27;error&#x27;: &#x27;in...used before.&#x27;} == {&#x27;error&#x27;: &#x27;in... claim &#x27;jti&#x27;&quot;}
FAILED tests/oidc/test_jwt_client_authentication.py::test_same_jti_twice[memory] - assert {&#x27;error&#x27;: &#x27;in...used before.&#x27;} == {&#x27;error&#x27;: &#x27;in... claim &#x27;jti&#x27;&quot;}
==== 28 failed, 3717 passed, 85 skipped, 2460 warnings in 106.49s (0:01:46) ====</pre>

gns3-server
<pre>INFO     gns3server.compute.iou.iou_vm:iou_vm.py:885 IOU &quot;PC TEST 1&quot; [aaffe087-fc42-480b-8820-66bdb2ae5ade]: number of Ethernet adapters changed to 2
INFO     gns3server.compute.iou.iou_vm:iou_vm.py:913 IOU &quot;PC TEST 1&quot; [aaffe087-fc42-480b-8820-66bdb2ae5ade]: number of Serial adapters changed to 2
WARNING  gns3server.compute.iou.iou_vm:iou_vm.py:185 could not find default RAM and NVRAM values for iou.bin: [Errno 8] Exec format error: &#x27;/build/tmpi5in6_pt/images/IOU/iou.bin&#x27;
DEBUG    gns3server.compute.base_manager:base_manager.py:500 Searching for image &#x27;iou.bin&#x27; in &#x27;/build/tmpi5in6_pt/images/IOU&#x27;
INFO     gns3server.compute.iou.iou_vm:iou_vm.py:145 IOU &quot;PC TEST 1&quot; [aaffe087-fc42-480b-8820-66bdb2ae5ade]: IOU image updated to &quot;/build/tmpi5in6_pt/images/IOU/iou.bin&quot;
DEBUG    gns3server.utils.images:images.py:186 Calculating MD5 sum of `/build/tmpi5in6_pt/images/IOU/iou.bin`
DEBUG    gns3server.compute.base_manager:base_manager.py:529 Searching for image &#x27;/build/tmpi5in6_pt/images/IOU/iou.bin&#x27; in &#x27;/build/tmpi5in6_pt/images/IOU&#x27;
INFO     aiohttp.access:web_log.py:232 127.0.0.1 [04/May/2026:22:11:21 +0000] &quot;POST /v2/compute/projects/a1e920ca-338a-4e9f-b363-aa607b09dd80/iou/nodes HTTP/1.1&quot; 201 854 &quot;-&quot; &quot;Python/3.13 aiohttp/3.13.4&quot;
------------------------------ Captured log call -------------------------------
INFO     aiohttp.access:web_log.py:232 127.0.0.1 [04/May/2026:22:11:21 +0000] &quot;POST /v2/compute/projects/a1e920ca-338a-4e9f-b363-aa607b09dd80/iou/nodes/aaffe087-fc42-480b-8820-66bdb2ae5ade/adapters/0/ports/3/nio HTTP/1.1&quot; 409 382 &quot;-&quot; &quot;Python/3.13 aiohttp/3.13.4&quot;
=============================== warnings summary ===============================
tests/controller/test_import_project.py::test_import_project_containing_symlink
  /build/source/gns3server/utils/asyncio/aiozipstream.py:188: UserWarning: Duplicate name: &#x27;project.gns3&#x27;
    async for chunk in self._write(**kwargs):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/api/compute/test_iou.py::test_iou_nio_create_ethernet - AssertionError: assert 409 == 201
FAILED tests/handlers/api/compute/test_iou.py::test_iou_nio_create_ethernet_different_port - AssertionError: assert 409 == 201
= 2 failed, 857 passed, 1 skipped, 1 deselected, 1 warning, 6 rerun in 95.37s (0:01:35) =</pre>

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

python313Packages.swh-scheduler
<pre>  +     &#x27;kwargs&#x27;: &#x27;[Filtered]&#x27;,
  -     &#x27;args&#x27;: [
  -         &#x27;arg&#x27;,
  -     ],
  -     &#x27;kwargs&#x27;: {
  -         &#x27;kwarg&#x27;: &#x27;kwarg&#x27;,
  -     },
        &#x27;task_name&#x27;: &#x27;swh.scheduler.tests.tasks.error&#x27;,
    }
=========== 2 failed, 660 passed, 1 xfailed, 383 warnings in 50.02s ============
stopping postgresql
waiting for server to shut down....2026-05-04 22:17:07.587 UTC [523] LOG:  received fast shutdown request
2026-05-04 22:17:07.591 UTC [523] LOG:  aborting any active transactions
2026-05-04 22:17:07.594 UTC [523] LOG:  background worker &quot;logical replication launcher&quot; (PID 529) exited with exit code 1
2026-05-04 22:17:07.597 UTC [524] LOG:  shutting down
2026-05-04 22:17:07.598 UTC [524] LOG:  checkpoint starting: shutdown immediate
2026-05-04 22:17:07.836 UTC [524] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.026 s, sync=0.208 s, total=0.240 s; sync files=308, longest=0.006 s, average=0.001 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915790, redo lsn=0/1915790
2026-05-04 22:17:07.861 UTC [523] LOG:  database system is shut down
 done
server stopped</pre>

python314Packages.swh-scheduler
<pre>  +     &#x27;kwargs&#x27;: &#x27;[Filtered]&#x27;,
  -     &#x27;args&#x27;: [
  -         &#x27;arg&#x27;,
  -     ],
  -     &#x27;kwargs&#x27;: {
  -         &#x27;kwarg&#x27;: &#x27;kwarg&#x27;,
  -     },
        &#x27;task_name&#x27;: &#x27;swh.scheduler.tests.tasks.error&#x27;,
    }
=========== 2 failed, 660 passed, 1 xfailed, 394 warnings in 42.08s ============
stopping postgresql
waiting for server to shut down....2026-05-04 22:17:34.794 UTC [525] LOG:  received fast shutdown request
2026-05-04 22:17:34.807 UTC [525] LOG:  aborting any active transactions
2026-05-04 22:17:34.809 UTC [525] LOG:  background worker &quot;logical replication launcher&quot; (PID 531) exited with exit code 1
2026-05-04 22:17:34.809 UTC [526] LOG:  shutting down
2026-05-04 22:17:34.814 UTC [526] LOG:  checkpoint starting: shutdown immediate
.2026-05-04 22:17:36.196 UTC [526] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.024 s, sync=1.332 s, total=1.388 s; sync files=308, longest=0.009 s, average=0.005 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915790, redo lsn=0/1915790
2026-05-04 22:17:36.203 UTC [525] LOG:  database system is shut down
 done
server stopped</pre>
