From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dask-awkward: mark as broken for dask > 2025.4.0
Date: Tue, 30 Sep 2025 22:12:05 +0000
Message-ID: <446595.c3353957963@nixpkgs.nixlore.dev>
In-Reply-To: <446595@nixpkgs.nixlore.dev>
References: <446595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446595#issuecomment-3353957963
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446595`
Commit: `09ed088032cb6bdc25261e3492c4cadee0df0cdc`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist
- skytemple
- skytemple.dist
- tartube
- tartube.dist

  :x: 22 packages failed to build:

- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.halide (python312Packages.halide.lib)
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.swcgeom
- python312Packages.swcgeom.dist
- python312Packages.torcheval
- python312Packages.torcheval.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.halide (python313Packages.halide.lib)
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.swcgeom
- python313Packages.swcgeom.dist
- python313Packages.torcheval
- python313Packages.torcheval.dist

  :white_check_mark: 925 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- apkleaks
- apkleaks.dist
- backgroundremover
- backgroundremover.dist
- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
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
- deface
- deface.dist
- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- easyocr (python313Packages.easyocr)
- easyocr.dist (python313Packages.easyocr.dist)
- eliot-tree
- eliot-tree.dist
- exo
- exo.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- home-assistant-component-tests.dremel_3d_printer
- home-assistant-component-tests.environment_canada
- hp2p
- hydrus
- hydrus.doc
- immich-machine-learning
- immich-machine-learning.dist
- jadx
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- multiqc
- multiqc.dist
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- newelle
- ome_zarr (python313Packages.ome-zarr)
- ome_zarr.dist (python313Packages.ome-zarr.dist)
- owocr
- owocr.dist
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- prowler
- prowler.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.aplpy
- python312Packages.aplpy.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.backtesting
- python312Packages.backtesting.dist
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.batchgenerators
- python312Packages.batchgenerators.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.bokeh
- python312Packages.bokeh.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.casa-formats-io
- python312Packages.casa-formats-io.dist
- python312Packages.cf-xarray
- python312Packages.cf-xarray.dist
- python312Packages.chart-studio
- python312Packages.chart-studio.dist
- python312Packages.coiled
- python312Packages.coiled.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.crate
- python312Packages.crate.dist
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
- python312Packages.dask
- python312Packages.dask-gateway
- python312Packages.dask-gateway.dist
- python312Packages.dask-glm
- python312Packages.dask-glm.dist
- python312Packages.dask-image
- python312Packages.dask-image.dist
- python312Packages.dask-jobqueue
- python312Packages.dask-jobqueue.dist
- python312Packages.dask-ml
- python312Packages.dask-ml.dist
- python312Packages.dask-mpi
- python312Packages.dask-mpi.dist
- python312Packages.dask-yarn
- python312Packages.dask-yarn.dist
- python312Packages.dask.dist
- python312Packages.distributed
- python312Packages.distributed.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python312Packages.dremel3dpy
- python312Packages.dremel3dpy.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python312Packages.easyocr
- python312Packages.easyocr.dist
- python312Packages.eliot
- python312Packages.eliot.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.env-canada
- python312Packages.env-canada.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.fast-array-utils
- python312Packages.fast-array-utils.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.fastmri
- python312Packages.fastmri.dist
- python312Packages.fmpy
- python312Packages.fmpy.dist
- python312Packages.formulaic
- python312Packages.formulaic.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.glymur
- python312Packages.glymur.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.handout
- python312Packages.handout.dist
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
- python312Packages.imagecorruptions
- python312Packages.imagecorruptions.dist
- python312Packages.imageio
- python312Packages.imageio.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.intake
- python312Packages.intake-parquet
- python312Packages.intake-parquet.dist
- python312Packages.intake.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.itables
- python312Packages.itables.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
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
- python312Packages.lime
- python312Packages.lime.dist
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
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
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
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.molbar
- python312Packages.molbar.dist
- python312Packages.moviepy
- python312Packages.moviepy.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.multiscale-spatial-image
- python312Packages.multiscale-spatial-image.dist
- python312Packages.mung
- python312Packages.mung.dist
- python312Packages.muscima
- python312Packages.muscima.dist
- python312Packages.napari-svg
- python312Packages.napari-svg.dist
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
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.ome-zarr
- python312Packages.ome-zarr.dist
- python312Packages.omrdatasettools
- python312Packages.omrdatasettools.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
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
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pims
- python312Packages.pims.dist
- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.plotly
- python312Packages.plotly.dist
- python312Packages.plotpy
- python312Packages.plotpy.dist
- python312Packages.psd-tools
- python312Packages.psd-tools.dist
- python312Packages.pvextractor
- python312Packages.pvextractor.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pyinterp
- python312Packages.pyinterp.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyreadstat
- python312Packages.pyreadstat.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.qcodes
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.qcodes.dist
- python312Packages.rawpy
- python312Packages.rawpy.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.rembg
- python312Packages.rembg.dist
- python312Packages.reproject
- python312Packages.reproject.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.scanpy
- python312Packages.scanpy.dist
- python312Packages.scikit-bio
- python312Packages.scikit-bio.dist
- python312Packages.scikit-image
- python312Packages.scikit-image.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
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
- python312Packages.slicedimage
- python312Packages.slicedimage.dist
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
- python312Packages.sparse
- python312Packages.sparse.dist
- python312Packages.spectral-cube
- python312Packages.spectral-cube.dist
- python312Packages.st-pages
- python312Packages.st-pages.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.streamlit
- python312Packages.streamlit.dist
- python312Packages.streamz
- python312Packages.streamz.dist
- python312Packages.stumpy
- python312Packages.stumpy.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.swifter
- python312Packages.swifter.dist
- python312Packages.synergy
- python312Packages.synergy.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.test-tube
- python312Packages.test-tube.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tifffile
- python312Packages.tifffile.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.tsfresh
- python312Packages.tsfresh.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.viser
- python312Packages.viser.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.webdataset
- python312Packages.webdataset.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.aplpy
- python313Packages.aplpy.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.casa-formats-io
- python313Packages.casa-formats-io.dist
- python313Packages.cf-xarray
- python313Packages.cf-xarray.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.crate
- python313Packages.crate.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.dask
- python313Packages.dask-gateway
- python313Packages.dask-gateway.dist
- python313Packages.dask-glm
- python313Packages.dask-glm.dist
- python313Packages.dask-image
- python313Packages.dask-image.dist
- python313Packages.dask-jobqueue
- python313Packages.dask-jobqueue.dist
- python313Packages.dask-ml
- python313Packages.dask-ml.dist
- python313Packages.dask-mpi
- python313Packages.dask-mpi.dist
- python313Packages.dask-yarn
- python313Packages.dask-yarn.dist
- python313Packages.dask.dist
- python313Packages.distributed
- python313Packages.distributed.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.dremel3dpy
- python313Packages.dremel3dpy.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.eliot
- python313Packages.eliot.dist
- python313Packages.env-canada
- python313Packages.env-canada.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.fast-array-utils
- python313Packages.fast-array-utils.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.fmpy
- python313Packages.fmpy.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.glymur
- python313Packages.glymur.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.handout
- python313Packages.handout.dist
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
- python313Packages.imagecorruptions
- python313Packages.imagecorruptions.dist
- python313Packages.imageio
- python313Packages.imageio.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.intake
- python313Packages.intake-parquet
- python313Packages.intake-parquet.dist
- python313Packages.intake.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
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
- python313Packages.lime
- python313Packages.lime.dist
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
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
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
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.multiscale-spatial-image
- python313Packages.multiscale-spatial-image.dist
- python313Packages.mung
- python313Packages.mung.dist
- python313Packages.muscima
- python313Packages.muscima.dist
- python313Packages.napari-svg
- python313Packages.napari-svg.dist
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
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.omrdatasettools
- python313Packages.omrdatasettools.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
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
- python313Packages.pims
- python313Packages.pims.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.plotpy
- python313Packages.plotpy.dist
- python313Packages.psd-tools
- python313Packages.psd-tools.dist
- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pyinterp
- python313Packages.pyinterp.dist
- python313Packages.pyreadstat
- python313Packages.pyreadstat.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.qcodes-contrib-drivers.dist
- python313Packages.qcodes.dist
- python313Packages.rawpy
- python313Packages.rawpy.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.reproject
- python313Packages.reproject.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.scikit-image
- python313Packages.scikit-image.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python313Packages.slicedimage
- python313Packages.slicedimage.dist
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
- python313Packages.sparse
- python313Packages.sparse.dist
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- streamlit (python313Packages.streamlit)
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.streamz
- python313Packages.streamz.dist
- python313Packages.stumpy
- python313Packages.stumpy.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.swifter
- python313Packages.swifter.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.tifffile
- python313Packages.tifffile.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.tsfresh
- python313Packages.tsfresh.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.viser
- python313Packages.viser.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.webdataset
- python313Packages.webdataset.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- quark-engine
- quark-engine.dist
- rclip
- rclip.dist
- rembg
- rembg.dist
- rimsort
- serenityos-emoji-font
- streamcontroller
- supergee
- tartube-yt-dlp
- tartube-yt-dlp.dist
- theharvester
- theharvester.dist
- tocpdf
- tocpdf.dist
- unbook
- unstructured-api
- waypaper
- waypaper.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

beets-unstable
<pre>play								play
playlist							playlist
plexupdate							plexupdate
random								random
replace							      &lt;
replaygain							replaygain
rewrite								rewrite
scrub								scrub
smartplaylist							smartplaylist
sonosupdate							sonosupdate
spotify								spotify
subsonicplaylist						subsonicplaylist
subsonicupdate							subsonicupdate
substitute							substitute
the								the
thumbnails							thumbnails
types								types
unimported							unimported
web								web
zero								zero</pre>

python312Packages.ax-platform
<pre>  )
) is not an instance of &lt;class &#x27;gpytorch.kernels.scale_kernel.ScaleKernel&#x27;&gt;
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_get_model - AttributeError: &#x27;MultiTaskGP&#x27; object has no attribute &#x27;task_covar_module&#x27;. Did you mean: &#x27;covar_module&#x27;?
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_pass_customized_prior - AttributeError: &#x27;ProductKernel&#x27; object has no attribute &#x27;base_kernel&#x27;
FAILED ax/models/tests/test_botorch_model.py::LegacyBoTorchGeneratorTest::test_fixed_prior_LegacyBoTorchGenerator - AttributeError: &#x27;ProductKernel&#x27; object has no attribute &#x27;base_kernel&#x27;
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_discrete_too_many_choices - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_mixed_alternating - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
FAILED ax/models/torch/tests/test_surrogate.py::SurrogateTest::test_construct_model - AssertionError: 6 != 4
FAILED ax/models/torch/tests/test_surrogate.py::SurrogateTest::test_fit_multiple_model_configs - AssertionError: ProductKernel(
  (kernels): ModuleList(
    (0): LinearKernel(
      (raw_variance_constraint): Positive()
    )
    (1): IndexKernel(
      (raw_var_constraint): Positive()
    )
  )
) is not an instance of &lt;class &#x27;gpytorch.kernels.linear_kernel.LinearKernel&#x27;&gt;
FAILED ax/utils/testing/tests/test_mock.py::TestMock::test_mixed_optimizer_mocks - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
== 12 failed, 1348 passed, 99 deselected, 9002 warnings in 441.09s (0:07:21) ===</pre>

python312Packages.halide
<pre>	117 - correctness_div_round_to_zero (ILLEGAL)           correctness
	140 - correctness_float16_t (ILLEGAL)                   correctness
	204 - correctness_image_io (ILLEGAL)                    correctness
	216 - correctness_interleave (ILLEGAL)                  correctness
	217 - correctness_interleave_rgb (ILLEGAL)              correctness
	238 - correctness_lossless_cast (ILLEGAL)               correctness
	250 - correctness_mul_div_mod (ILLEGAL)                 correctness
	257 - correctness_narrow_predicates (ILLEGAL)           correctness
	315 - correctness_simd_op_check_x86 (ILLEGAL)           correctness
	345 - correctness_tiled_matmul (ILLEGAL)                correctness
	370 - correctness_vector_cast (ILLEGAL)                 correctness
	372 - correctness_vector_math (ILLEGAL)                 correctness
	374 - correctness_vector_reductions (ILLEGAL)           correctness
	392 - correctness_atomics (ILLEGAL)                     correctness multithreaded
	409 - correctness_nested_shiftinwards (ILLEGAL)         correctness multithreaded
	656 - python_apps_blur_app (ILLEGAL)                    python
	658 - python_apps_local_laplacian_app (ILLEGAL)         python
	659 - python_correctness_addconstant_test (ILLEGAL)     python
	664 - python_correctness_boundary_conditions (ILLEGAL)  python
Errors while running CTest</pre>

python312Packages.sasmodels
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/bzvrg3w5fl6814rw2q4fly92pz53mdq8-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;hatchling.build&#x27;

ERROR Backend &#x27;hatchling.build&#x27; is not available.</pre>

python312Packages.torcheval
<pre>  /nix/store/22vy876sg7p3h7jmc3r9spybxzmhbvdy-python3.12-scikit-learn-1.7.1/lib/python3.12/site-packages/sklearn/metrics/_classification.py:1731: UndefinedMetricWarning: Recall is ill-defined and being set to 0.0 in labels with no true samples. Use `zero_division` parameter to control this behavior.
    _warn_prf(average, modifier, f&quot;{metric.capitalize()} is&quot;, result.shape[0])

tests/metrics/classification/test_binned_auprc.py::TestBinaryBinnedAUPRC::test_binned_auprc_class_valid_input
tests/metrics/classification/test_binned_auprc.py::TestBinaryBinnedAUPRC::test_with_randomized_binary_data_getter_single_task
  /build/source/torcheval/metrics/classification/binned_auprc.py:167: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    return torch.tensor(result, device=self.device).nan_to_num(nan=0.0)

tests/metrics/classification/test_binned_precision_recall_curve.py::TestMulticlassBinnedPrecisionRecallCurve::test_multiclass_binned_precision_recall_curve_class_base
tests/metrics/classification/test_binned_precision_recall_curve.py::TestMulticlassBinnedPrecisionRecallCurve::test_multiclass_binned_precision_recall_curve_class_invalid_input
  /build/source/torcheval/metrics/classification/binned_precision_recall_curve.py:198: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    else torch.tensor(threshold, device=self.device)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_update_input_shape_different - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/functional/classification/test_auroc.py::TestBinaryAUROC::test_auroc_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/window/test_auroc.py::TestWindowedBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
====== 4 failed, 429 passed, 10 skipped, 88 warnings in 180.93s (0:03:00) ======</pre>

python313Packages.ax-platform
<pre>  )
) is not an instance of &lt;class &#x27;gpytorch.kernels.scale_kernel.ScaleKernel&#x27;&gt;
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_get_model - AttributeError: &#x27;MultiTaskGP&#x27; object has no attribute &#x27;task_covar_module&#x27;. Did you mean: &#x27;covar_module&#x27;?
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_pass_customized_prior - AttributeError: &#x27;ProductKernel&#x27; object has no attribute &#x27;base_kernel&#x27;
FAILED ax/models/tests/test_botorch_model.py::LegacyBoTorchGeneratorTest::test_fixed_prior_LegacyBoTorchGenerator - AttributeError: &#x27;ProductKernel&#x27; object has no attribute &#x27;base_kernel&#x27;
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_discrete_too_many_choices - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_mixed_alternating - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
FAILED ax/models/torch/tests/test_surrogate.py::SurrogateTest::test_construct_model - AssertionError: 6 != 4
FAILED ax/models/torch/tests/test_surrogate.py::SurrogateTest::test_fit_multiple_model_configs - AssertionError: ProductKernel(
  (kernels): ModuleList(
    (0): LinearKernel(
      (raw_variance_constraint): Positive()
    )
    (1): IndexKernel(
      (raw_var_constraint): Positive()
    )
  )
) is not an instance of &lt;class &#x27;gpytorch.kernels.linear_kernel.LinearKernel&#x27;&gt;
FAILED ax/utils/testing/tests/test_mock.py::TestMock::test_mixed_optimizer_mocks - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
== 12 failed, 1348 passed, 99 deselected, 8999 warnings in 428.47s (0:07:08) ===</pre>

python313Packages.sasmodels
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/g5f076y19h1z7gbggv0kg3ssm0llqmzy-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
    ...&lt;4 lines&gt;...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;hatchling.build&#x27;

ERROR Backend &#x27;hatchling.build&#x27; is not available.</pre>

python313Packages.torcheval
<pre>    _warn_prf(average, modifier, f&quot;{metric.capitalize()} is&quot;, result.shape[0])

tests/metrics/classification/test_binned_auprc.py::TestBinaryBinnedAUPRC::test_binned_auprc_class_valid_input
tests/metrics/classification/test_binned_auprc.py::TestBinaryBinnedAUPRC::test_with_randomized_binary_data_getter_single_task
  /build/source/torcheval/metrics/classification/binned_auprc.py:167: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    return torch.tensor(result, device=self.device).nan_to_num(nan=0.0)

tests/metrics/classification/test_binned_precision_recall_curve.py::TestMulticlassBinnedPrecisionRecallCurve::test_multiclass_binned_precision_recall_curve_class_base
tests/metrics/classification/test_binned_precision_recall_curve.py::TestMulticlassBinnedPrecisionRecallCurve::test_multiclass_binned_precision_recall_curve_class_invalid_input
  /build/source/torcheval/metrics/classification/binned_precision_recall_curve.py:198: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    else torch.tensor(threshold, device=self.device)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_update_input_shape_different - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/functional/classification/test_auroc.py::TestBinaryAUROC::test_auroc_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/functional/classification/test_auroc.py::TestMulticlassAUROC::test_auroc_base - ValueError: Number of classes in y_true not equal to the number of columns in &#x27;y_score&#x27;
FAILED tests/metrics/window/test_auroc.py::TestWindowedBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
====== 5 failed, 428 passed, 10 skipped, 89 warnings in 177.75s (0:02:57) ======</pre>
