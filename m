From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-pkcs11: 0.9.3 -> 0.9.4
Date: Thu, 11 Jun 2026 19:26:40 +0000
Message-ID: <509720.c4684181889@nixpkgs.nixlore.dev>
In-Reply-To: <509720@nixpkgs.nixlore.dev>
References: <509720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509720#issuecomment-4684181889
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509720`
Commit: `a947f261163d9fa137914db5c2dd25c4f1f74507`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- checkov
- netbox_4_4
- python313Packages.langchain-experimental
- python313Packages.reflex-chakra
- python314Packages.langchain-experimental
- python314Packages.reflex-chakra

  :x: 23 packages failed to build:

- canaille
- paperless-ngx
- picosnitch
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.corner
- python313Packages.executorch
- python313Packages.lerobot
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nutpie
- python313Packages.pymc
- python313Packages.swh-export
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python314Packages.arviz-plots
- python314Packages.ax-platform
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.swh-export
- swh

  :white_check_mark: 467 packages built:

- aider-chat-full
- aider-chat-with-browser
- aider-chat-with-help
- alpaca
- apkleaks
- authentik
- azure-cli-extensions.rdbms-connect
- contact
- crewai (python313Packages.crewai)
- cve-bin-tool
- das
- deeptools
- dvc (python313Packages.dvc)
- dvc-with-remotes
- esphome
- esptool
- flatten-references-graph
- froide
- froide-govplan
- glitchtip
- harlequin
- heretic (python313Packages.heretic-llm)
- hp2p
- jadx
- langgraph-cli (python313Packages.langgraph-cli)
- lasuite-docs
- lasuite-meet
- libretranslate (python313Packages.libretranslate)
- maigret
- marimo (python313Packages.marimo)
- meshtastic
- mlflow-server
- multiqc
- netbox (netbox_4_5)
- newelle
- nominatim
- open-webui
- oterm
- overturemaps
- patroni
- pgadmin4
- pgadmin4-desktopmode
- pgcli (python313Packages.pgcli)
- phonemizer (python313Packages.phonemizer)
- prowler
- py-wacz (python313Packages.wacz)
- pyhanko-cli
- pyspread
- python313Packages.aioasuswrt
- python313Packages.aiosql
- python313Packages.altair
- python313Packages.amd-quark
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.asyncssh
- python313Packages.backtesting
- python313Packages.bokeh
- python313Packages.bsuite
- python313Packages.bumps
- python313Packages.certomancer
- python313Packages.cltk
- python313Packages.clu
- python313Packages.coiled
- python313Packages.compressai
- python313Packages.csvw
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.databricks-sdk
- python313Packages.django-pgactivity
- python313Packages.django-pglock
- python313Packages.django-postgres-partition
- python313Packages.django-tenants
- python313Packages.dm-sonnet
- python313Packages.dvc-hdfs
- python313Packages.dvc-ssh
- python313Packages.dvclive
- python313Packages.energyflow
- python313Packages.experiment-utilities
- python313Packages.explorerscript
- python313Packages.extra-streamlit-components
- python313Packages.fastai
- python313Packages.folium
- python313Packages.formulaic
- python313Packages.frictionless
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.gradio
- python313Packages.great-tables
- python313Packages.gto
- python313Packages.harlequin-postgres
- python313Packages.holoviews
- python313Packages.hvplot
- python313Packages.igraph
- python313Packages.inequality
- python313Packages.intake
- python313Packages.iplotx
- python313Packages.itables
- python313Packages.k-diffusion
- python313Packages.kmapper
- python313Packages.kokoro
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.layoutparser
- python313Packages.leidenalg
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.lifelines
- python313Packages.linearmodels
- python313Packages.livelossplot
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.lxmf
- python313Packages.mapclassify
- python313Packages.mayim
- python313Packages.meshtastic
- python313Packages.misaki
- python313Packages.mlcroissant
- python313Packages.mlflow
- python313Packages.modelsearch
- python313Packages.momepy
- python313Packages.msticpy
- python313Packages.narwhals
- python313Packages.nbsmoke
- python313Packages.netbox-attachments
- python313Packages.netbox-bgp
- python313Packages.netbox-contract
- python313Packages.netbox-documents
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.netbox-topology-views
- python313Packages.neurokit2
- python313Packages.niaarm
- python313Packages.niworkflows
- python313Packages.nomadnet
- python313Packages.nominatim-api
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.osmnx
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.panel
- python313Packages.pdfplumber
- python313Packages.pgspecial
- python313Packages.pgvector
- python313Packages.plopp
- python313Packages.plotly
- python313Packages.plotnine
- python313Packages.pproxy
- python313Packages.psycopg
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.pybids
- python313Packages.pyhanko
- python313Packages.pymoo
- python313Packages.pyreadstat
- python313Packages.pytest-postgresql
- python313Packages.python-pkcs11
- python313Packages.reflex
- python313Packages.requests-hardened
- rns (python313Packages.rns)
- python313Packages.sagemaker-mlflow
- python313Packages.sasmodels
- python313Packages.scikit-tda
- python313Packages.scmrepo
- python313Packages.segments
- python313Packages.shimmy
- python313Packages.shiny
- python313Packages.skops
- python313Packages.skrl
- python313Packages.skytemple-dtef
- python313Packages.skytemple-files
- python313Packages.skytemple-ssb-debugger
- python313Packages.smolagents
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- spyder (python313Packages.spyder)
- python313Packages.sqlframe
- python313Packages.sshfs
- python313Packages.st-pages
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python313Packages.svgdigitizer
- python313Packages.swh-auth
- python313Packages.swh-core
- python313Packages.swh-journal
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-web-client
- python313Packages.synergy
- python313Packages.tcia-utils
- python313Packages.templateflow
- python313Packages.tensorflow-datasets
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.torchtune
- python313Packages.translatehtml
- python313Packages.txtai
- python313Packages.unstructured-inference
- python313Packages.vega
- python313Packages.vegafusion
- python313Packages.vmas
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python313Packages.wandb
- whisperx (python313Packages.whisperx)
- python313Packages.wktutils
- python313Packages.xhtml2pdf
- python314Packages.aioasuswrt
- python314Packages.aiosql
- python314Packages.altair
- python314Packages.amd-quark
- python314Packages.asyncssh
- python314Packages.backtesting
- python314Packages.bokeh
- python314Packages.bsuite
- python314Packages.bumps
- python314Packages.certomancer
- python314Packages.coiled
- python314Packages.compressai
- python314Packages.crewai
- python314Packages.csvw
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.databricks-sdk
- python314Packages.django-pgactivity
- python314Packages.django-pglock
- python314Packages.django-postgres-partition
- python314Packages.django-tenants
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-ssh
- python314Packages.dvclive
- python314Packages.experiment-utilities
- python314Packages.explorerscript
- python314Packages.extra-streamlit-components
- python314Packages.folium
- python314Packages.formulaic
- python314Packages.frictionless
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.gradio
- python314Packages.great-tables
- python314Packages.gto
- python314Packages.harlequin-postgres
- python314Packages.heretic-llm
- python314Packages.holoviews
- python314Packages.hvplot
- python314Packages.igraph
- python314Packages.inequality
- python314Packages.intake
- python314Packages.iplotx
- python314Packages.itables
- python314Packages.k-diffusion
- python314Packages.kmapper
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.layoutparser
- python314Packages.leidenalg
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.lifelines
- python314Packages.linearmodels
- python314Packages.livelossplot
- python314Packages.lxmf
- python314Packages.mapclassify
- python314Packages.marimo
- python314Packages.mayim
- python314Packages.meshtastic
- python314Packages.misaki
- python314Packages.mlcroissant
- python314Packages.mlflow
- python314Packages.modelsearch
- python314Packages.momepy
- python314Packages.msticpy
- python314Packages.narwhals
- python314Packages.nbsmoke
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.neurokit2
- python314Packages.niaarm
- python314Packages.niworkflows
- python314Packages.nomadnet
- python314Packages.nominatim-api
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.osmnx
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.panel
- python314Packages.pdfplumber
- python314Packages.pgcli
- python314Packages.pgspecial
- python314Packages.pgvector
- python314Packages.phonemizer
- python314Packages.plopp
- python314Packages.plotly
- python314Packages.plotnine
- python314Packages.pproxy
- python314Packages.psycopg
- python314Packages.pyannote-audio
- python314Packages.pyannote-pipeline
- python314Packages.pybids
- python314Packages.pyhanko
- python314Packages.pymoo
- python314Packages.pyreadstat
- python314Packages.pytest-postgresql
- python314Packages.python-pkcs11
- python314Packages.reflex
- python314Packages.requests-hardened
- python314Packages.rns
- python314Packages.sagemaker-mlflow
- python314Packages.sasmodels
- python314Packages.scikit-tda
- python314Packages.scmrepo
- python314Packages.segments
- python314Packages.shiny
- python314Packages.skops
- python314Packages.skytemple-dtef
- python314Packages.skytemple-files
- python314Packages.skytemple-ssb-debugger
- python314Packages.smolagents
- python314Packages.spacy-loggers
- python314Packages.spyder
- python314Packages.sqlframe
- python314Packages.sshfs
- python314Packages.st-pages
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.streamlit-folium
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-notify
- python314Packages.svgdigitizer
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.swh-journal
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.synergy
- python314Packages.tcia-utils
- python314Packages.templateflow
- python314Packages.txtai
- python314Packages.unstructured-inference
- python314Packages.vega
- python314Packages.vegafusion
- python314Packages.wacz
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- python314Packages.wandb
- python314Packages.whisperx
- python314Packages.wktutils
- python314Packages.xhtml2pdf
- quark-engine
- rembg
- sasview
- skytemple
- sptk
- strictdoc
- supercell-wx
- tandoor-recipes
- tests.home-assistant-components.asuswrt
- tests.home-assistant-components.sftp_storage
- theharvester
- tocpdf
- tpm2-pkcs11
- tpm2-pkcs11-abrmd
- tpm2-pkcs11-esapi
- tpm2-pkcs11-fapi
- tts
- umap
- unstructured-api
- weblate
- whisper-ctranslate2

---

Error logs: `x86_64-linux`

canaille
<pre>DEBUG    canaille.scim.client.execute_scim_user_action:actor.py:192 Received args=(&#x27;1abf4e16-f9f5-1040-9f87-25852cced315&#x27;, &#x27;67360488-f9f5-1040-8059-25852cced315&#x27;, &#x27;save&#x27;) kwargs={}.
INFO     canaille:client.py:93 SCIM protocol not supported by client Localhost Client
DEBUG    canaille.scim.client.execute_scim_user_action:actor.py:197 Completed after 883.11ms.
--------------------------- Captured stdout teardown ---------------------------
[2026-06-11 15:25:12,300] - None - DEBUG in actor: Received args=(&#x27;1cd18fa2-f9f5-1040-9f95-25852cced315&#x27;, &#x27;67360488-f9f5-1040-8059-25852cced315&#x27;, &#x27;delete&#x27;) kwargs={}.
[2026-06-11 15:25:12,377] - None - INFO in client: SCIM protocol not supported by client Test Client
[2026-06-11 15:25:12,386] - None - DEBUG in actor: Completed after 72.28ms.
[2026-06-11 15:25:12,395] - None - DEBUG in actor: Received args=(&#x27;1abf4e16-f9f5-1040-9f87-25852cced315&#x27;, &#x27;67360488-f9f5-1040-8059-25852cced315&#x27;, &#x27;delete&#x27;) kwargs={}.
[2026-06-11 15:25:12,460] - None - INFO in client: SCIM protocol not supported by client Localhost Client
[2026-06-11 15:25:12,487] - None - DEBUG in actor: Completed after 81.59ms.
---------------------------- Captured log teardown -----------------------------
DEBUG    canaille.scim.client.execute_scim_user_action:actor.py:192 Received args=(&#x27;1cd18fa2-f9f5-1040-9f95-25852cced315&#x27;, &#x27;67360488-f9f5-1040-8059-25852cced315&#x27;, &#x27;delete&#x27;) kwargs={}.
INFO     canaille:client.py:93 SCIM protocol not supported by client Test Client
DEBUG    canaille.scim.client.execute_scim_user_action:actor.py:197 Completed after 72.28ms.
DEBUG    canaille.scim.client.execute_scim_user_action:actor.py:192 Received args=(&#x27;1abf4e16-f9f5-1040-9f87-25852cced315&#x27;, &#x27;67360488-f9f5-1040-8059-25852cced315&#x27;, &#x27;delete&#x27;) kwargs={}.
INFO     canaille:client.py:93 SCIM protocol not supported by client Localhost Client
DEBUG    canaille.scim.client.execute_scim_user_action:actor.py:197 Completed after 81.59ms.
=========================== short test summary info ============================
FAILED tests/scim/test_patch.py::test_patch_user_remove_attribute[ldap] - ldap.TIMEOUT
============ 1 failed, 3736 passed, 85 skipped in 902.88s (0:15:02) ============</pre>

picosnitch
<pre>shrinking /nix/store/3m3ah6nxk2s535jx0jcai2lgrzngsj5s-picosnitch-2.1.1/lib/python3.13/site-packages/picosnitch/bpf/picosnitch.bpf.o
patchelf: wrong ELF type
checking for references to /build/ in /nix/store/3m3ah6nxk2s535jx0jcai2lgrzngsj5s-picosnitch-2.1.1...
patchelf: wrong ELF type
patching script interpreter paths in /nix/store/3m3ah6nxk2s535jx0jcai2lgrzngsj5s-picosnitch-2.1.1
stripping (with command strip and flags -S -p) in  /nix/store/3m3ah6nxk2s535jx0jcai2lgrzngsj5s-picosnitch-2.1.1/lib /nix/store/3m3ah6nxk2s535jx0jcai2lgrzngsj5s-picosnitch-2.1.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/z8kzgqswwfw79cp41s9bg0vaa5shg90p-picosnitch-2.1.1-dist
checking for references to /build/ in /nix/store/z8kzgqswwfw79cp41s9bg0vaa5shg90p-picosnitch-2.1.1-dist...
patching script interpreter paths in /nix/store/z8kzgqswwfw79cp41s9bg0vaa5shg90p-picosnitch-2.1.1-dist
Rewriting #!/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13 to #!/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13
wrapping `/nix/store/3m3ah6nxk2s535jx0jcai2lgrzngsj5s-picosnitch-2.1.1/bin/picosnitch&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: picosnitch</pre>

python313Packages.arviz-plots
<pre>    │           theta      (hierarchy, ci_bound) float64 112B -0.07926 1.204 ... 0.7839
    │           tau        (ci_bound) float64 16B 0.4849 2.251
    └── Group: /twig
            Dimensions:    (ci_bound: 2, hierarchy: 7)
            Coordinates:
              * ci_bound   (ci_bound) &lt;U5 40B &#x27;lower&#x27; &#x27;upper&#x27;
              * hierarchy  (hierarchy) int64 56B 0 1 2 3 4 5 6
            Data variables:
                mu         (ci_bound) float64 16B -0.5305 2.531
                theta      (hierarchy, ci_bound) float64 112B -0.9648 2.121 ... -1.505 1.793
                tau        (ci_bound) float64 16B 0.1426 5.474,
    visuals={},
    alphas=(0.9, 1.1),
    kind=&#x27;kde&#x27;,
    point_estimate=&#x27;mean&#x27;,
    ci_kind=&#x27;eti&#x27;,
)

You can reproduce this example by temporarily adding @reproduce_failure(&#x27;6.151.10&#x27;, b&#x27;AABBAEEAQQBBAA==&#x27;) as a decorator on your test case
============ 1 failed, 683 passed, 4 skipped in 1430.95s (0:23:50) =============</pre>

python313Packages.ax-platform
<pre>ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning: invalid value encountered in sqrt
    return (r_hat, np.sqrt(var))

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/m0jj7rmwhhcdq0cfvl4p7syhzx4gqrs6-python3.13-botorch-0.17.2/lib/python3.13/site-packages/botorch/acquisition/analytic.py:343: NumericsWarning: ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.
    legacy_ei_numerics_warning(legacy_name=type(self).__name__)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_random_adapter.py::RandomAdapterTest::test_deduplicate - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/adapter/tests/test_torch_adapter.py::AdapterWithPLBOTest::test_plbo_validation_fails_with_allowed_and_disallowed_transform - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/adapter/tests/test_torch_adapter.py::AdapterWithPLBOTest::test_plbo_with_learned_objective_and_extra_metrics - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/analysis/tests/test_overview.py::TestOverview::test_offline - AssertionError: &lt;ax.core.analysis_card.ErrorAnalysisCard object at 0x7ffd780c72f0&gt; is an instance of &lt;class &#x27;ax.core.analysis_card.ErrorAnalysisCard&#x27;&gt;
SUBFAILED[jit_compile: True, use_input_warping: False, disable_progbar: True] ax/generation_strategy/tests/test_dispatch_utils.py::TestDispatchUtils::test_saas_options - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
== 5 failed, 1910 passed, 163 deselected, 1776 warnings in 5603.17s (1:33:23) ==</pre>

python313Packages.executorch
<pre>  File &quot;/build/executorch/extension/llm/tokenizers/test/test_python_bindings.py&quot;, line 94, in test_version
    self.assertEqual(pytorch_tokenizers.__version__, &quot;0.1.0&quot;)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 907, in assertEqual
    assertion_func(first, second, msg=msg)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 1273, in assertMultiLineEqual
    self.fail(self._formatMessage(msg, standardMsg))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 732, in fail
    raise self.failureException(msg)
AssertionError: &#x27;1.3.0&#x27; != &#x27;0.1.0&#x27;
- 1.3.0
+ 0.1.0

=========================== short test summary info ============================
FAILED extension/llm/tokenizers/test/test_python_bindings.py::TestPythonBindings::test_version - AssertionError: &#x27;1.3.0&#x27; != &#x27;0.1.0&#x27;
- 1.3.0
+ 0.1.0
==== 1 failed, 1341 passed, 12 skipped, 29 deselected in 5126.16s (1:25:26) ====</pre>

python313Packages.lerobot
<pre>tests/datasets/test_image_writer.py::test_save_image_pil_multiprocessing
  /build/source/tests/datasets/test_image_writer.py:235: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    assert list(saved_image.getdata()) == list(image_pil.getdata())

tests/utils/test_replay_buffer.py: 14 warnings
  /nix/store/n678a91as05dls78hghfcqygjq7s5h31-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/jit/_script.py:365: DeprecationWarning: `torch.jit.script_method` is deprecated. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/rl/test_learner_service.py::test_send_transitions - AssertionError: assert [b&#x27;transition...transition_3&#x27;] == [b&#x27;transition...tch_1batch_2&#x27;]

  Right contains one more item: b&#x27;batch_1batch_2&#x27;

  Full diff:
    [
        b&#x27;transition_1transition_2transition_3&#x27;,
  -     b&#x27;batch_1batch_2&#x27;,
    ]
= 1 failed, 1246 passed, 181 skipped, 155 deselected, 38 warnings in 2657.48s (0:44:17) =</pre>

python313Packages.mmengine
<pre>tests/test_visualizer/test_visualizer.py::TestVisualizer::test_chain_call
  /build/source/mmengine/visualization/visualizer.py:683: UserWarning: Warning: The circle is out of bounds, the drawn circle may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_bboxes
  /build/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_hooks/test_profiler_hook.py::TestProfilerHook::test_with_runner - AssertionError: No valid profiler activities found
= 1 failed, 786 passed, 124 skipped, 96 deselected, 447 warnings in 493.17s (0:08:13) =</pre>

python313Packages.swh-storage
<pre>ERROR swh/storage/tests/test_postgresql.py::TestStorage::test_content_metadata_add_duplicate - TimeoutError: Failed after 1 attempts
ERROR swh/storage/tests/test_postgresql.py::TestStorage::test_content_metadata_get - TimeoutError: Failed after 1 attempts
ERROR swh/storage/tests/test_postgresql.py::TestStorage::test_content_metadata_get_after - TimeoutError: Failed after 1 attempts
ERROR swh/storage/tests/test_postgresql.py::TestStorage::test_content_metadata_get_paginate - TimeoutError: Failed after 1 attempts
ERROR swh/storage/tests/test_postgresql.py::TestStorage::test_content_metadata_get_paginate_same_date - TimeoutError: Failed after 1 attempts
ERROR swh/storage/tests/test_postgresql.py::TestStorage::test_content_metadata_get_by_ids - TimeoutError: Failed after 1 attempts
ERROR swh/storage/tests/test_postgresql.py::TestStorage::test_content_metadata_get_authorities - TimeoutError: Failed after 1 attempts
ERROR swh/storage/tests/test_postgresql.py::TestStorage::test_origin_metadata_add - TimeoutError: Failed after 1 attempts
ERROR swh/storage/tests/test_postgresql.py::TestStorage::test_origin_metadata_add_duplicate - TimeoutError: Failed after 1 attempts
= 2163 passed, 46 skipped, 5 xfailed, 3 xpassed, 54 warnings, 616 errors in 546.18s (0:09:06) =
stopping postgresql
waiting for server to shut down....2026-06-11 15:26:30.677 UTC [800] LOG:  received fast shutdown request
2026-06-11 15:26:30.732 UTC [800] LOG:  aborting any active transactions
2026-06-11 15:26:30.737 UTC [800] LOG:  background worker &quot;logical replication launcher&quot; (PID 806) exited with exit code 1
2026-06-11 15:26:30.737 UTC [801] LOG:  shutting down
2026-06-11 15:26:30.806 UTC [801] LOG:  checkpoint starting: shutdown immediate
2026-06-11 15:26:31.317 UTC [801] LOG:  checkpoint complete: wrote 2 buffers (0.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.105 s, sync=0.074 s, total=0.581 s; sync files=1, longest=0.074 s, average=0.074 s; distance=145 kB, estimate=4071 kB; lsn=0/1977E40, redo lsn=0/1977E40
2026-06-11 15:26:31.339 UTC [800] LOG:  database system is shut down
 done
server stopped</pre>

python314Packages.arviz-plots
<pre>    │       Data variables:
    │           mu         (ci_bound) float64 16B 0.4389 1.671
    │           theta      (hierarchy, ci_bound) float64 112B -0.07926 1.204 ... 0.7839
    │           tau        (ci_bound) float64 16B 0.4849 2.251
    └── Group: /twig
            Dimensions:    (ci_bound: 2, hierarchy: 7)
            Coordinates:
              * ci_bound   (ci_bound) &lt;U5 40B &#x27;lower&#x27; &#x27;upper&#x27;
              * hierarchy  (hierarchy) int64 56B 0 1 2 3 4 5 6
            Data variables:
                mu         (ci_bound) float64 16B -0.5305 2.531
                theta      (hierarchy, ci_bound) float64 112B -0.9648 2.121 ... -1.505 1.793
                tau        (ci_bound) float64 16B 0.1426 5.474,
    visuals={},
    compact=False,
    combined=False,
)

You can reproduce this example by temporarily adding @reproduce_failure(&#x27;6.151.10&#x27;, b&#x27;AAAAAA==&#x27;) as a decorator on your test case
============ 3 failed, 681 passed, 4 skipped in 1202.32s (0:20:02) =============</pre>

python314Packages.ax-platform
<pre>  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning: invalid value encountered in sqrt
    return (r_hat, np.sqrt(var))

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/6dsdj6v99ywd056sc94hrd474kyn87bc-python3.14-botorch-0.17.2/lib/python3.14/site-packages/botorch/acquisition/analytic.py:343: NumericsWarning: ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.
    legacy_ei_numerics_warning(legacy_name=type(self).__name__)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_random_adapter.py::RandomAdapterTest::test_deduplicate - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/adapter/tests/test_registry.py::ModelRegistryTest::test_SAAS_MTGP - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/adapter/tests/test_torch_adapter.py::AdapterWithPLBOTest::test_plbo_validation_fails_with_allowed_and_disallowed_transform - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/adapter/tests/test_torch_adapter.py::AdapterWithPLBOTest::test_plbo_with_learned_objective_and_extra_metrics - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/analysis/tests/test_overview.py::TestOverview::test_offline - AssertionError: &lt;ax.core.analysis_card.ErrorAnalysisCard object at 0x7ffd6e889b50&gt; is an instance of &lt;class &#x27;ax.core.analysis_card.ErrorAnalysisCard&#x27;&gt;
SUBFAILED[jit_compile: True, use_input_warping: False, disable_progbar: True] ax/generation_strategy/tests/test_dispatch_utils.py::TestDispatchUtils::test_saas_options - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
== 6 failed, 1909 passed, 163 deselected, 1794 warnings in 5279.65s (1:27:59) ==</pre>

python314Packages.mmengine
<pre>tests/test_visualizer/test_visualizer.py::TestVisualizer::test_chain_call
  /build/source/mmengine/visualization/visualizer.py:683: UserWarning: Warning: The circle is out of bounds, the drawn circle may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_bboxes
  /build/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_hooks/test_profiler_hook.py::TestProfilerHook::test_with_runner - AssertionError: No valid profiler activities found
= 1 failed, 786 passed, 124 skipped, 96 deselected, 519 warnings in 426.24s (0:07:06) =</pre>

python314Packages.swh-export
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 1.11.7
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/91insdcxgjldd15qhiahnkkddn4ahzvd-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
    ...&lt;4 lines&gt;...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;setuptools.build_meta&#x27;

ERROR Backend &#x27;setuptools.build_meta&#x27; is not available.</pre>
