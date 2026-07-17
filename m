From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sentry-sdk: 2.64.0 -> 2.66.0
Date: Fri, 17 Jul 2026 10:17:29 +0000
Message-ID: <542770.c5001999699@nixpkgs.nixlore.dev>
In-Reply-To: <542770@nixpkgs.nixlore.dev>
References: <542770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542770#issuecomment-5001999699
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542770`
Commit: `6f278e1520cd4ebf1d3fe64bffcc5164c0f9b6fb`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 7 packages failed to build:

- canaille
- mozphab
- octoprint
- python313Packages.llama-index-node-parser-docling
- python313Packages.textnets
- python314Packages.llama-index-node-parser-docling
- python314Packages.textnets

  :white_check_mark: 185 packages built:

- adscan
- aider-chat-full
- aider-chat-with-help
- alerta-server
- alpaca
- authentik
- codecov-cli
- gitingest (python314Packages.gitingest)
- glitchtip
- gns3-gui
- gns3-server
- inventree
- kdePackages.drkonqi
- lasuite-docs
- lasuite-drive
- lasuite-meet
- ledfx
- libretranslate (python314Packages.libretranslate)
- litellm
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- mistral-vibe
- moodle-dl
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python314Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python314Packages.netbox-contract)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python314Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python314Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python314Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python314Packages.netbox-topology-views)
- newelle
- notus-scanner (python314Packages.notus-scanner)
- ospd-openvas
- pretix
- proton-vpn
- proton-vpn-cli
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.comet-ml
- python313Packages.cometx
- python313Packages.fastai
- python313Packages.fireworks-ai
- python313Packages.gitingest
- python313Packages.k-diffusion
- python313Packages.kokoro
- python313Packages.langchain-fireworks
- python313Packages.libretranslate
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.notus-scanner
- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon
- python313Packages.sentry-sdk
- python313Packages.skrl
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.swh-auth
- python313Packages.swh-core
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.textacy
- python313Packages.translatehtml
- python313Packages.wandb
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.comet-ml
- python314Packages.cometx
- python314Packages.fastai
- python314Packages.fireworks-ai
- python314Packages.k-diffusion
- python314Packages.kokoro
- python314Packages.langchain-fireworks
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon
- python314Packages.sentry-sdk
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.swh-export
- python314Packages.swh-journal
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.textacy
- python314Packages.translatehtml
- python314Packages.wandb
- skytemple
- swh
- tests.home-assistant-components.sentry
- weblate

---

python313Packages.textnets
<pre> - Adding .pdm-build/textnets/_ext.pxd -&gt; textnets/_ext.pxd
 - Adding .pdm-build/textnets/_ext.pyx -&gt; textnets/_ext.pyx
 - Adding .pdm-build/textnets/_util.py -&gt; textnets/_util.py
 - Adding .pdm-build/textnets/config.py -&gt; textnets/config.py
 - Adding .pdm-build/textnets/corpus.py -&gt; textnets/corpus.py
 - Adding .pdm-build/textnets/examples.py -&gt; textnets/examples.py
 - Adding .pdm-build/textnets/network.py -&gt; textnets/network.py
 - Adding .pdm-build/textnets/viz.py -&gt; textnets/viz.py
 - Adding textnets-0.10.5.dist-info/RECORD -&gt; textnets-0.10.5.dist-info/RECORD
Successfully built textnets-0.10.5-cp313-cp313-manylinux_2_42_x86_64.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/textnets-0.10.5...OK
Repacking wheel as ./textnets-0.10.5-cp313-cp313-manylinux_2_42_x86_64.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for textnets-0.10.5-cp313-cp313-manylinux_2_42_x86_64.whl
  - pandas&lt;3.0.0,&gt;=2.2.3 not satisfied by version 3.0.4</pre>

python314Packages.textnets
<pre> - Adding .pdm-build/textnets/_ext.pxd -&gt; textnets/_ext.pxd
 - Adding .pdm-build/textnets/_ext.pyx -&gt; textnets/_ext.pyx
 - Adding .pdm-build/textnets/_util.py -&gt; textnets/_util.py
 - Adding .pdm-build/textnets/config.py -&gt; textnets/config.py
 - Adding .pdm-build/textnets/corpus.py -&gt; textnets/corpus.py
 - Adding .pdm-build/textnets/examples.py -&gt; textnets/examples.py
 - Adding .pdm-build/textnets/network.py -&gt; textnets/network.py
 - Adding .pdm-build/textnets/viz.py -&gt; textnets/viz.py
 - Adding textnets-0.10.5.dist-info/RECORD -&gt; textnets-0.10.5.dist-info/RECORD
Successfully built textnets-0.10.5-cp314-cp314-manylinux_2_42_x86_64.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/textnets-0.10.5...OK
Repacking wheel as ./textnets-0.10.5-cp314-cp314-manylinux_2_42_x86_64.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for textnets-0.10.5-cp314-cp314-manylinux_2_42_x86_64.whl
  - pandas&lt;3.0.0,&gt;=2.2.3 not satisfied by version 3.0.4</pre>
