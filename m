From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.narwhals: disable tests that segfault on darwin
Date: Wed, 05 Nov 2025 21:37:19 +0000
Message-ID: <458901.c3493612612@nixpkgs.nixlore.dev>
In-Reply-To: <458901@nixpkgs.nixlore.dev>
References: <458901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458901#issuecomment-3493612612
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458901`
Commit: `505587cdf642c111087967397be7424dcf2b8ab6`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :x: 11 packages failed to build:

- alpaca
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist

  :white_check_mark: 578 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- apkleaks
- apkleaks.dist
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- calibre
- checkov
- checkov.dist
- contact
- contact.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- cve-bin-tool
- cve-bin-tool.dist
- das
- das.dist
- deeptools
- deeptools.dist
- exo
- exo.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- hp2p
- jadx
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- multiqc
- multiqc.dist
- newelle
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- prowler
- prowler.dist
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.backtesting
- python312Packages.backtesting.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets-audible
- python312Packages.beets-audible.dist
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.bokeh
- python312Packages.bokeh.dist
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.chart-studio
- python312Packages.chart-studio.dist
- python312Packages.coiled
- python312Packages.coiled.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash-bootstrap-templates
- python312Packages.dash-bootstrap-templates.dist
- python312Packages.dash.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.formulaic
- python312Packages.formulaic.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.holistic-trace-analysis
- python312Packages.holistic-trace-analysis.dist
- python312Packages.holoviews
- python312Packages.holoviews.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.itables
- python312Packages.itables.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.lifelines
- python312Packages.lifelines.dist
- python312Packages.linearmodels
- python312Packages.linearmodels.dist
- python312Packages.livelossplot
- python312Packages.livelossplot.dist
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
- python312Packages.marimo
- python312Packages.marimo.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.nbsmoke
- python312Packages.nbsmoke.dist
- python312Packages.neurokit2
- python312Packages.neurokit2.dist
- python312Packages.niaarm
- python312Packages.niaarm.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.panel
- python312Packages.panel.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.plotly
- python312Packages.plotly.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyreadstat
- python312Packages.pyreadstat.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- python312Packages.st-pages
- python312Packages.st-pages.dist
- python312Packages.streamlit
- python312Packages.streamlit.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.synergy
- python312Packages.synergy.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
- python313Packages.holoviews
- python313Packages.holoviews.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist
- python313Packages.linearmodels
- python313Packages.linearmodels.dist
- python313Packages.livelossplot
- python313Packages.livelossplot.dist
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
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pyreadstat
- python313Packages.pyreadstat.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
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
- python313Packages.st-pages
- python313Packages.st-pages.dist
- streamlit (python313Packages.streamlit)
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- quark-engine
- quark-engine.dist
- rembg
- rembg.dist
- skytemple
- skytemple.dist
- supergee
- theharvester
- theharvester.dist
- tocpdf
- tocpdf.dist
- tts
- tts.dist
- unbook
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

python312Packages.lerobot
<pre>tests/datasets/test_dataset_utils.py ........                            [ 12%]
tests/datasets/test_datasets.py ........................ss...........    [ 16%]
tests/datasets/test_delta_timestamps.py ......                           [ 16%]
tests/datasets/test_image_transforms.py .............................    [ 19%]
tests/datasets/test_image_writer.py ................................     [ 22%]
tests/datasets/test_online_buffer.py .........                           [ 22%]
tests/datasets/test_quantiles_dataset_integration.py ......              [ 23%]
tests/datasets/test_sampler.py ....                                      [ 23%]
tests/datasets/test_streaming.py .............                           [ 24%]
tests/datasets/test_visualize_dataset.py s                               [ 25%]
tests/envs/test_envs.py sssssssss                                        [ 25%]
tests/motors/test_motors_bus.py .............................            [ 28%]
tests/optim/test_optimizers.py ............                              [ 29%]
tests/optim/test_schedulers.py ..                                        [ 29%]
tests/policies/hilserl/test_modeling_classifier.py .ssss                 [ 30%]
tests/policies/pi0_pi05/test_pi0.py ss                                   [ 30%]
tests/policies/pi0_pi05/test_pi05.py ss                                  [ 30%]
tests/policies/test_policies.py ....ssssssss...                          [ 31%]
tests/policies/test_sac_config.py ..........                             [ 32%]
tests/policies/test_sac_policy.py ......../nix/store/zmxd2m3pzig3zz9lasc61qf36nndhmgm-pytest-check-hook/nix-support/setup-hook: line 23:  1378 Killed                     /nix/store/qlz1jypzdb320jp0ci0igxg2ghf0974d-python3-3.12.11/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python312Packages.torchcrepe
<pre>        try:
            from torchcodec.decoders import AudioDecoder
        except ImportError as e:
&gt;           raise ImportError(
                &quot;TorchCodec is required for load_with_torchcodec. &quot; &quot;Please install torchcodec to use this function.&quot;
            ) from e
E           ImportError: TorchCodec is required for load_with_torchcodec. Please install torchcodec to use this function.

/nix/store/5rzyfgbgyv3lq26dr4fq7zvpn968zi7i-python3.12-torchaudio-2.9.0/lib/python3.12/site-packages/torchaudio/_torchcodec.py:84: ImportError
=============================== warnings summary ===============================
tests/test_core.py::test_infer_tiny
tests/test_core.py::test_infer_tiny
  /build/source/tests/test_core.py:25: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    diff = np.abs(activation - activation_tiny)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_core.py::test_embed_tiny - ImportError: TorchCodec is required for load_with_torchcodec. Please install torchcodec to use this function.
ERROR tests/test_core.py::test_embed_full - ImportError: TorchCodec is required for load_with_torchcodec. Please install torchcodec to use this function.
============= 5 passed, 1 skipped, 2 warnings, 2 errors in 15.44s ==============</pre>

python313Packages.ax-platform
<pre>  invalid value encountered in divide

ax/service/tests/test_report_utils.py::ReportUtilsTest::test_skip_contour_high_dimensional
  /build/source/ax/service/tests/test_report_utils.py:512: DeprecationWarning:

  Passing in a `search_space` to initialize a generator from a registry is being deprecated. `experiment` is now a required input for initializing `Adapters`. Please use `experiment` when initializing generators going forward. Support for `search_space` will be removed in Ax 0.7.0.

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/x1rdpx37v2q51yvcyjk531fajgd5drhh-python3.13-botorch-0.16.0/lib/python3.13/site-packages/botorch/acquisition/analytic.py:340: NumericsWarning:

  ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_torch_adapter.py::TorchAdapterTest::test_fitting_auxiliary_experiment_dataset - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
== 1 failed, 1473 passed, 100 deselected, 7180 warnings in 1187.43s (0:19:47) ==</pre>

python313Packages.lerobot
<pre>tests/datasets/test_dataset_utils.py ........                            [ 12%]
tests/datasets/test_datasets.py ........................ss...........    [ 16%]
tests/datasets/test_delta_timestamps.py ......                           [ 16%]
tests/datasets/test_image_transforms.py .............................    [ 19%]
tests/datasets/test_image_writer.py ................................     [ 22%]
tests/datasets/test_online_buffer.py .........                           [ 22%]
tests/datasets/test_quantiles_dataset_integration.py ......              [ 23%]
tests/datasets/test_sampler.py ....                                      [ 23%]
tests/datasets/test_streaming.py .............                           [ 24%]
tests/datasets/test_visualize_dataset.py s                               [ 25%]
tests/envs/test_envs.py sssssssss                                        [ 25%]
tests/motors/test_motors_bus.py .............................            [ 28%]
tests/optim/test_optimizers.py ............                              [ 29%]
tests/optim/test_schedulers.py ..                                        [ 29%]
tests/policies/hilserl/test_modeling_classifier.py .ssss                 [ 30%]
tests/policies/pi0_pi05/test_pi0.py ss                                   [ 30%]
tests/policies/pi0_pi05/test_pi05.py ss                                  [ 30%]
tests/policies/test_policies.py ....ssssssss...                          [ 31%]
tests/policies/test_sac_config.py ..........                             [ 32%]
tests/policies/test_sac_policy.py ......../nix/store/44nfmrh2ny1csdk0z2xz3lj1s83l6aj6-pytest-check-hook/nix-support/setup-hook: line 23:  1379 Killed                     /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.torchcrepe
<pre>        try:
            from torchcodec.decoders import AudioDecoder
        except ImportError as e:
&gt;           raise ImportError(
                &quot;TorchCodec is required for load_with_torchcodec. &quot; &quot;Please install torchcodec to use this function.&quot;
            ) from e
E           ImportError: TorchCodec is required for load_with_torchcodec. Please install torchcodec to use this function.

/nix/store/85xy60bqj6p0crhvm7kadynk15fyyrrq-python3.13-torchaudio-2.9.0/lib/python3.13/site-packages/torchaudio/_torchcodec.py:84: ImportError
=============================== warnings summary ===============================
tests/test_core.py::test_infer_tiny
tests/test_core.py::test_infer_tiny
  /build/source/tests/test_core.py:25: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    diff = np.abs(activation - activation_tiny)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_core.py::test_embed_tiny - ImportError: TorchCodec is required for load_with_torchcodec. Please install torchcodec to use this function.
ERROR tests/test_core.py::test_embed_full - ImportError: TorchCodec is required for load_with_torchcodec. Please install torchcodec to use this function.
============= 5 passed, 1 skipped, 2 warnings, 2 errors in 14.96s ==============</pre>
