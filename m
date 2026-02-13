From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dask: 2025.12.0 -> 2026.1.1
Date: Fri, 13 Feb 2026 00:32:48 +0000
Message-ID: <480703.c3894153551@nixpkgs.nixlore.dev>
In-Reply-To: <480703@nixpkgs.nixlore.dev>
References: <480703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480703#issuecomment-3894153551
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480703`
Commit: `1525223b61ac10a5c551f0e3a75da9ed42679574`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist
- python314Packages.napari
- python314Packages.napari.dist
- tartube
- tartube.dist

  :x: 20 packages failed to build:

- ome_zarr (python313Packages.ome-zarr)
- ome_zarr.dist (python313Packages.ome-zarr.dist)
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python314Packages.eliot
- python314Packages.eliot.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.streamz
- python314Packages.streamz.dist

  :white_check_mark: 848 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- apkleaks
- apkleaks.dist
- babeldoc
- babeldoc.dist
- backgroundremover
- backgroundremover.dist
- checkov
- checkov.dist
- contact
- contact.dist
- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist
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
- easyocr (python313Packages.easyocr)
- easyocr.dist (python313Packages.easyocr.dist)
- eliot-tree
- eliot-tree.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- hp2p
- hydrus
- hydrus.doc
- immich-machine-learning
- immich-machine-learning.dist
- jadx
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- meshtastic
- meshtastic.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- multiqc
- multiqc.dist
- napari
- napari.dist
- newelle
- owocr
- owocr.dist
- prowler
- prowler.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.aplpy
- python313Packages.aplpy.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.arviz.dist
- python313Packages.awkward
- python313Packages.awkward-cpp
- python313Packages.awkward-cpp.dist
- python313Packages.awkward-pandas
- python313Packages.awkward-pandas.dist
- python313Packages.awkward.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.brax
- python313Packages.brax.dist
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
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.color-matcher
- python313Packages.color-matcher.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist
- python313Packages.crate
- python313Packages.crate.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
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
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.dremel3dpy
- python313Packages.dremel3dpy.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.eliot
- python313Packages.eliot.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.env-canada
- python313Packages.env-canada.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.extra-streamlit-components
- python313Packages.extra-streamlit-components.dist
- python313Packages.fast-array-utils
- python313Packages.fast-array-utils.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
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
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.halide (python313Packages.halide.lib)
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
- python313Packages.lerobot
- python313Packages.lerobot.dist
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
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.multiscale-spatial-image
- python313Packages.multiscale-spatial-image.dist
- python313Packages.mung
- python313Packages.mung.dist
- python313Packages.muscima
- python313Packages.muscima.dist
- python313Packages.napari
- python313Packages.napari-svg
- python313Packages.napari-svg.dist
- python313Packages.napari.dist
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
- python313Packages.nutpie
- python313Packages.nutpie.dist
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
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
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
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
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
- python313Packages.rendercanvas
- python313Packages.rendercanvas.dist
- python313Packages.reproject
- python313Packages.reproject.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.scikit-image
- python313Packages.scikit-image.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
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
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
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
- python313Packages.streamz
- python313Packages.streamz.dist
- python313Packages.stumpy
- python313Packages.stumpy.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.sunpy
- python313Packages.sunpy.dist
- python313Packages.swcgeom
- python313Packages.swcgeom.dist
- python313Packages.swifter
- python313Packages.swifter.dist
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
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.tifffile
- python313Packages.tifffile.dist
- python313Packages.tsfresh
- python313Packages.tsfresh.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.uproot
- python313Packages.uproot.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.viser
- python313Packages.viser.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.webdataset
- python313Packages.webdataset.dist
- python313Packages.xclim
- python313Packages.xclim.dist
- python314Packages.albumentations
- python314Packages.albumentations.dist
- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.anndata
- python314Packages.anndata.dist
- python314Packages.aplpy
- python314Packages.aplpy.dist
- python314Packages.array-api-compat
- python314Packages.array-api-compat.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.awkward
- python314Packages.awkward-cpp
- python314Packages.awkward-cpp.dist
- python314Packages.awkward-pandas
- python314Packages.awkward-pandas.dist
- python314Packages.awkward.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.casa-formats-io
- python314Packages.casa-formats-io.dist
- python314Packages.cf-xarray
- python314Packages.cf-xarray.dist
- python314Packages.chart-studio
- python314Packages.chart-studio.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.color-matcher
- python314Packages.color-matcher.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.correctionlib
- python314Packages.correctionlib.dist
- python314Packages.crate
- python314Packages.crate.dist
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.dask
- python314Packages.dask-gateway
- python314Packages.dask-gateway.dist
- python314Packages.dask-glm
- python314Packages.dask-glm.dist
- python314Packages.dask-image
- python314Packages.dask-image.dist
- python314Packages.dask-jobqueue
- python314Packages.dask-jobqueue.dist
- python314Packages.dask-ml
- python314Packages.dask-ml.dist
- python314Packages.dask-mpi
- python314Packages.dask-mpi.dist
- python314Packages.dask-yarn
- python314Packages.dask-yarn.dist
- python314Packages.dask.dist
- python314Packages.distributed
- python314Packages.distributed.dist
- python314Packages.dremel3dpy
- python314Packages.dremel3dpy.dist
- python314Packages.dscribe
- python314Packages.dscribe.dist
- python314Packages.easyocr
- python314Packages.easyocr.dist
- python314Packages.env-canada
- python314Packages.env-canada.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.fast-array-utils
- python314Packages.fast-array-utils.dist
- python314Packages.fastmri
- python314Packages.fastmri.dist
- python314Packages.formulaic
- python314Packages.formulaic.dist
- python314Packages.glymur
- python314Packages.glymur.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.gym
- python314Packages.gym.dist
- python314Packages.halide (python314Packages.halide.lib)
- python314Packages.handout
- python314Packages.handout.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.holistic-trace-analysis
- python314Packages.holistic-trace-analysis.dist
- python314Packages.holoviews
- python314Packages.holoviews.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.igraph
- python314Packages.igraph.dist
- python314Packages.imagecorruptions
- python314Packages.imagecorruptions.dist
- python314Packages.imageio
- python314Packages.imageio.dist
- python314Packages.insightface
- python314Packages.insightface.dist
- python314Packages.intake
- python314Packages.intake-parquet
- python314Packages.intake-parquet.dist
- python314Packages.intake.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.lime
- python314Packages.lime.dist
- python314Packages.linearmodels
- python314Packages.linearmodels.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.molbar
- python314Packages.molbar.dist
- python314Packages.moviepy
- python314Packages.moviepy.dist
- python314Packages.mplhep
- python314Packages.mplhep.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.multiscale-spatial-image
- python314Packages.multiscale-spatial-image.dist
- python314Packages.mung
- python314Packages.mung.dist
- python314Packages.muscima
- python314Packages.muscima.dist
- python314Packages.napari-svg
- python314Packages.napari-svg.dist
- python314Packages.narwhals
- python314Packages.narwhals.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.omrdatasettools
- python314Packages.omrdatasettools.dist
- python314Packages.open-clip-torch
- python314Packages.open-clip-torch.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.panel
- python314Packages.panel.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pims
- python314Packages.pims.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.plotpy
- python314Packages.plotpy.dist
- python314Packages.psd-tools
- python314Packages.psd-tools.dist
- python314Packages.pvextractor
- python314Packages.pvextractor.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pyinterp
- python314Packages.pyinterp.dist
- python314Packages.pyreadstat
- python314Packages.pyreadstat.dist
- python314Packages.pyrender
- python314Packages.pyrender.dist
- python314Packages.qcodes
- python314Packages.qcodes-contrib-drivers
- python314Packages.qcodes-contrib-drivers.dist
- python314Packages.qcodes.dist
- python314Packages.rawpy
- python314Packages.rawpy.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.rembg
- python314Packages.rembg.dist
- python314Packages.rendercanvas
- python314Packages.rendercanvas.dist
- python314Packages.reproject
- python314Packages.reproject.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.scanpy
- python314Packages.scanpy.dist
- python314Packages.scikit-bio
- python314Packages.scikit-bio.dist
- python314Packages.scikit-image
- python314Packages.scikit-image.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.skytemple-dtef
- python314Packages.skytemple-dtef.dist
- python314Packages.skytemple-files
- python314Packages.skytemple-files.dist
- python314Packages.skytemple-ssb-debugger
- python314Packages.skytemple-ssb-debugger.dist
- python314Packages.slicedimage
- python314Packages.slicedimage.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.sparse
- python314Packages.sparse.dist
- python314Packages.spectral-cube
- python314Packages.spectral-cube.dist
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
- python314Packages.stumpy
- python314Packages.stumpy.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- python314Packages.sunpy
- python314Packages.sunpy.dist
- python314Packages.swcgeom
- python314Packages.swcgeom.dist
- python314Packages.swifter
- python314Packages.swifter.dist
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.tifffile
- python314Packages.tifffile.dist
- python314Packages.tsfresh
- python314Packages.tsfresh.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.uproot
- python314Packages.uproot.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.viser
- python314Packages.viser.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.webdataset
- python314Packages.webdataset.dist
- python314Packages.xclim
- python314Packages.xclim.dist
- quark-engine
- quark-engine.dist
- rclip
- rclip.dist
- rembg
- rembg.dist
- rimsort
- sasview
- sasview.dist
- serenityos-emoji-font
- skytemple
- skytemple.dist
- sptk
- streamcontroller
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info
- tahoe-lafs.man
- tartube-yt-dlp
- tartube-yt-dlp.dist
- tests.home-assistant-component-tests.dremel_3d_printer
- tests.home-assistant-component-tests.environment_canada
- theharvester
- theharvester.dist
- tocpdf
- tocpdf.dist
- tts
- tts.dist
- unstructured-api
- waypaper
- waypaper.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

ome_zarr
<pre>FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-scale-from_array-V04] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-scale-from_array-V05] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-noop-from_array-V01] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-noop-from_array-V02] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-noop-from_array-V03] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-noop-from_array-V04] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-noop-from_array-V05] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-scale-from_array-V01] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-scale-from_array-V02] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-scale-from_array-V03] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-scale-from_array-V04] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-scale-from_array-V05] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-noop-from_array-V01] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-noop-from_array-V02] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-noop-from_array-V03] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-noop-from_array-V04] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-noop-from_array-V05] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_two_label_images[from_array-V04] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_two_label_images[from_array-V05] - TypeError: Group.create_array() got an unexpected keyword argument 'zarr_fo...
=== 147 failed, 333 passed, 3 skipped, 29 deselected, 22 warnings in 51.02s ====</pre>

python313Packages.odc-geo
<pre>E        +    where <Geographic 2D CRS: EPSG:4326>\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS('GEOGCRS["WGS 84",ENSEMBLE["World Geodetic System 1984 ensemble",MEMBER["World Geodetic System 1984 (Transit)"],ME...2925199433]],USAGE[SCOPE["Horizontal component of 3D system."],AREA["World."],BBOX[-90,-180,90,180]],ID["EPSG",4326]]').proj
E        +      where CRS('GEOGCRS["WGS 84",ENSEMBLE["World Geodetic System 1984 ensemble",MEMBER["World Geodetic System 1984 (Transit)"],ME...2925199433]],USAGE[SCOPE["Horizontal component of 3D system."],AREA["World."],BBOX[-90,-180,90,180]],ID["EPSG",4326]]') = GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE["Horizontal component of 3D system."],AREA["World."],BBOX[-90,-180,90,180]],ID["EPSG",4326]]')).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE["Horizontal component of 3D system."],AREA["World."],BBOX[-90,-180,90,180]],ID["EPSG",4326]]')) = <odc.geo._xr_interop.ODCExtensionDs object at 0x7ffec85779b0>.geobox
E        +          where <odc.geo._xr_interop.ODCExtensionDs object at 0x7ffec85779b0> = <xarray.Dataset> Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array<chunksize=(1, 4, 4), meta=np.ndarray>\n    c            (dim_0) int64 24B 2 3 4.odc

tests/test_xr_interop.py:499: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_xr_interop.py::test_xr_reproject[None-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[None-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-xx_time1] - assert None is not None
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 21.42s =</pre>

python313Packages.torchrl
<pre>  File "/build/source/test/test_distributed.py", line 320, in _test_distributed_collector_class
    for data in collector:
                ^^^^^^^^^
  File "/nix/store/izgiljhnww6vifbyqn25arzhdvdami4p-python3.13-torchrl-0.11.1/lib/python3.13/site-packages/torchrl/collectors/_base.py", line 952, in __iter__
    yield from self.iterator()
  File "/nix/store/izgiljhnww6vifbyqn25arzhdvdami4p-python3.13-torchrl-0.11.1/lib/python3.13/site-packages/torchrl/collectors/distributed/generic.py", line 988, in iterator
    yield from self._iterator_dist()
  File "/nix/store/izgiljhnww6vifbyqn25arzhdvdami4p-python3.13-torchrl-0.11.1/lib/python3.13/site-packages/torchrl/collectors/distributed/generic.py", line 1012, in _iterator_dist
    data, total_frames, ready_worker_idx = self._next_async(
                                           ~~~~~~~~~~~~~~~~^
        total_frames, trackers
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/izgiljhnww6vifbyqn25arzhdvdami4p-python3.13-torchrl-0.11.1/lib/python3.13/site-packages/torchrl/collectors/distributed/generic.py", line 1113, in _next_async
    if self._store.get(f"NODE_{rank}_status") == b"done":
       ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
torch.distributed.DistStoreError: wait timeout after 10000ms, keys: /NODE_1_status
= 1 failed, 21154 passed, 3090 skipped, 2456 deselected, 82770 warnings in 2375.28s (0:39:35) =
<sys>:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.eliot
<pre>    add_destination(messages.append)

eliot/tests/test_validation.py::EndToEndValidationTests::test_correctFromMessageType
  /build/source/eliot/tests/test_validation.py:888: DeprecationWarning: MessageType.__call__() is deprecated since 1.11.0, use MessageType.log() instead.
    msg = self.MESSAGE().bind(key=123)

eliot/tests/test_validation.py::EndToEndValidationTests::test_incorrectFromMessageType
  /build/source/eliot/tests/test_validation.py:898: DeprecationWarning: MessageType.__call__() is deprecated since 1.11.0, use MessageType.log() instead.
    msg = self.MESSAGE().bind(key="123")

eliot/tests/test_validation.py::EndToEndValidationTests::test_omitLoggerFromActionType
  /build/source/eliot/tests/test_validation.py:917: DeprecationWarning: add_destination is deprecated since 1.1.0. Use add_destinations instead.
    add_destination(messages.append)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED eliot/tests/test_coroutines.py::CoroutineTests::test_await_inherits_coroutine_contexts - RuntimeError: There is no current event loop in thread 'MainThread'.
FAILED eliot/tests/test_coroutines.py::CoroutineTests::test_interleaved_coroutines - RuntimeError: There is no current event loop in thread 'MainThread'.
FAILED eliot/tests/test_coroutines.py::CoroutineTests::test_multiple_coroutines_contexts - RuntimeError: There is no current event loop in thread 'MainThread'.
========== 3 failed, 473 passed, 26 skipped, 4776 warnings in 47.10s ===========</pre>

python314Packages.odc-geo
<pre>E        +    where <Geographic 2D CRS: EPSG:4326>\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS('GEOGCRS["WGS 84",ENSEMBLE["World Geodetic System 1984 ensemble",MEMBER["World Geodetic System 1984 (Transit)"],ME...2925199433]],USAGE[SCOPE["Horizontal component of 3D system."],AREA["World."],BBOX[-90,-180,90,180]],ID["EPSG",4326]]').proj
E        +      where CRS('GEOGCRS["WGS 84",ENSEMBLE["World Geodetic System 1984 ensemble",MEMBER["World Geodetic System 1984 (Transit)"],ME...2925199433]],USAGE[SCOPE["Horizontal component of 3D system."],AREA["World."],BBOX[-90,-180,90,180]],ID["EPSG",4326]]') = GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE["Horizontal component of 3D system."],AREA["World."],BBOX[-90,-180,90,180]],ID["EPSG",4326]]')).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE["Horizontal component of 3D system."],AREA["World."],BBOX[-90,-180,90,180]],ID["EPSG",4326]]')) = <odc.geo._xr_interop.ODCExtensionDs object at 0x7ffeb0465490>.geobox
E        +          where <odc.geo._xr_interop.ODCExtensionDs object at 0x7ffeb0465490> = <xarray.Dataset> Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array<chunksize=(1, 4, 4), meta=np.ndarray>\n    c            (dim_0) int64 24B 2 3 4.odc

tests/test_xr_interop.py:499: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_xr_interop.py::test_xr_reproject[None-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[None-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-xx_time1] - assert None is not None
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 13.89s =</pre>

python314Packages.streamz
<pre>===Flaky Test Report===

test_tcp passed 1 out of the required 1 times. Success!
test_tcp_async failed (2 runs remaining out of 3).
	<class 'UnboundLocalError'>
	cannot access local variable 'sock2' where it is not associated with a value
	[<TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/runner.py:344>, <TracebackEntry /nix/store/ipcpi4wy0hpinwaw10d6cvb5xpxifd7j-python3.14-flaky-3.8.1/lib/python3.14/site-packages/flaky/flaky_pytest_plugin.py:146>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:512>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:167>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/logging.py:850>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/capture.py:900>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/skipping.py:263>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:121>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/runner.py:178>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/python.py:1671>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:512>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:167>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:53>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_result.py:103>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:38>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:121>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/python.py:157>, <TracebackEntry /build/source/streamz/utils_test.py:65>, <TracebackEntry /nix/store/7ky4wybrxppa8d4vss22vh9xj7dw3lwm-python3.14-tornado-6.5.2/lib/python3.14/site-packages/tornado/ioloop.py:547>, <TracebackEntry /nix/store/7ky4wybrxppa8d4vss22vh9xj7dw3lwm-python3.14-tornado-6.5.2/lib/python3.14/site-packages/tornado/gen.py:802>, <TracebackEntry /build/source/streamz/tests/test_sources.py:77>]
test_tcp_async failed (1 runs remaining out of 3).
	<class 'TimeoutError'>
	Operation timed out after 60 seconds
	[<TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/runner.py:344>, <TracebackEntry /nix/store/ipcpi4wy0hpinwaw10d6cvb5xpxifd7j-python3.14-flaky-3.8.1/lib/python3.14/site-packages/flaky/flaky_pytest_plugin.py:146>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:512>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:167>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/logging.py:850>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/capture.py:900>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/skipping.py:263>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:121>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/runner.py:178>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/python.py:1671>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:512>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:167>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:53>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_result.py:103>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:38>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:121>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/python.py:157>, <TracebackEntry /build/source/streamz/utils_test.py:65>, <TracebackEntry /nix/store/7ky4wybrxppa8d4vss22vh9xj7dw3lwm-python3.14-tornado-6.5.2/lib/python3.14/site-packages/tornado/ioloop.py:542>]
test_tcp_async failed; it passed 0 out of the required 1 times.
	<class 'TimeoutError'>
	Operation timed out after 60 seconds
	[<TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/runner.py:344>, <TracebackEntry /nix/store/ipcpi4wy0hpinwaw10d6cvb5xpxifd7j-python3.14-flaky-3.8.1/lib/python3.14/site-packages/flaky/flaky_pytest_plugin.py:146>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:512>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:167>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/logging.py:850>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/capture.py:900>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/skipping.py:263>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:121>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/runner.py:178>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/python.py:1671>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:512>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:167>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:53>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_result.py:103>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:38>, <TracebackEntry /nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:121>, <TracebackEntry /nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/python.py:157>, <TracebackEntry /build/source/streamz/utils_test.py:65>, <TracebackEntry /nix/store/7ky4wybrxppa8d4vss22vh9xj7dw3lwm-python3.14-tornado-6.5.2/lib/python3.14/site-packages/tornado/ioloop.py:542>]

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED streamz/tests/test_sources.py::test_tcp_async - TimeoutError: Operation timed out after 60 seconds
= 1 failed, 1013 passed, 442 skipped, 13 deselected, 8 xfailed, 96 xpassed, 15 warnings in 150.59s (0:02:30) =</pre>
