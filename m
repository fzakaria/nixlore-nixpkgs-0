From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.11] python3Packages.pillow-heif: patch CVE-2026-28231
Date: Mon, 11 May 2026 10:45:04 +0000
Message-ID: <518910.c4419906622@nixpkgs.nixlore.dev>
In-Reply-To: <518910@nixpkgs.nixlore.dev>
References: <518910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518910#issuecomment-4419906622
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518910`
Commit: `2b373a41363b0b179094e6d53c761dcde8b8f4b8`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist
- tartube
- tartube.dist

  :x: 12 packages failed to build:

- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.sunpy
- python312Packages.sunpy.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.sunpy
- python313Packages.sunpy.dist

  :white_check_mark: 657 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- apkleaks
- apkleaks.dist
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
- mealie
- mealie.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- multiqc
- multiqc.dist
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- newelle
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- ome_zarr (python313Packages.ome-zarr)
- ome_zarr.dist (python313Packages.ome-zarr.dist)
- owocr
- owocr.dist
- paperless-ngx
- paperless-ngx.dist
- prowler
- prowler.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.aplpy
- python312Packages.aplpy.dist
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.batchgenerators
- python312Packages.batchgenerators.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.chart-studio
- python312Packages.chart-studio.dist
- python312Packages.color-matcher
- python312Packages.color-matcher.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash-bootstrap-templates
- python312Packages.dash-bootstrap-templates.dist
- python312Packages.dash.dist
- python312Packages.dask-image
- python312Packages.dask-image.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.dremel3dpy
- python312Packages.dremel3dpy.dist
- python312Packages.easyocr
- python312Packages.easyocr.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.env-canada
- python312Packages.env-canada.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.fastmri
- python312Packages.fastmri.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.glymur
- python312Packages.glymur.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.halide (python312Packages.halide.lib)
- python312Packages.handout
- python312Packages.handout.dist
- python312Packages.holistic-trace-analysis
- python312Packages.holistic-trace-analysis.dist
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
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.lime
- python312Packages.lime.dist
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
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.moviepy
- python312Packages.moviepy.dist
- python312Packages.mung
- python312Packages.mung.dist
- python312Packages.muscima
- python312Packages.muscima.dist
- python312Packages.napari-svg
- python312Packages.napari-svg.dist
- python312Packages.neurokit2
- python312Packages.neurokit2.dist
- python312Packages.niaarm
- python312Packages.niaarm.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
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
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pillow-heif
- python312Packages.pillow-heif.dist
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
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.rawpy
- python312Packages.rawpy.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.rembg
- python312Packages.rembg.dist
- python312Packages.rendercanvas
- python312Packages.rendercanvas.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.scikit-image
- python312Packages.scikit-image.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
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
- python312Packages.spectral-cube
- python312Packages.spectral-cube.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.synergy
- python312Packages.synergy.dist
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
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.viser
- python312Packages.viser.dist
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.wagtail
- python312Packages.wagtail-factories
- python312Packages.wagtail-factories.dist
- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python312Packages.wagtail-modeladmin
- python312Packages.wagtail-modeladmin.dist
- python312Packages.wagtail.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.webdataset
- python312Packages.webdataset.dist
- python312Packages.willow
- python312Packages.willow.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.aplpy
- python313Packages.aplpy.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.color-matcher
- python313Packages.color-matcher.dist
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
- python313Packages.dask-image
- python313Packages.dask-image.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.dremel3dpy
- python313Packages.dremel3dpy.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.env-canada
- python313Packages.env-canada.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.glymur
- python313Packages.glymur.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.halide (python313Packages.halide.lib)
- python313Packages.handout
- python313Packages.handout.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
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
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.lime
- python313Packages.lime.dist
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
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.mung
- python313Packages.mung.dist
- python313Packages.muscima
- python313Packages.muscima.dist
- python313Packages.napari-svg
- python313Packages.napari-svg.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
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
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pillow-heif
- python313Packages.pillow-heif.dist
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
- python313Packages.pyrender
- python313Packages.pyrender.dist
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
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.scikit-image
- python313Packages.scikit-image.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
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
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.viser
- python313Packages.viser.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist
- python313Packages.wagtail.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.webdataset
- python313Packages.webdataset.dist
- python313Packages.willow
- python313Packages.willow.dist
- quark-engine
- quark-engine.dist
- rclip
- rclip.dist
- rembg
- rembg.dist
- rimsort
- serenityos-emoji-font
- skytemple
- skytemple.dist
- streamcontroller
- szurubooru.server
- szurubooru.server.dist
- tartube-yt-dlp
- tartube-yt-dlp.dist
- theharvester
- theharvester.dist
- tts
- tts.dist
- waypaper
- waypaper.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python312Packages.ax-platform
<pre>adding &#x27;website/static/img/database-solid.svg&#x27;
adding &#x27;website/static/img/dice-solid.svg&#x27;
adding &#x27;website/static/img/favicon.png&#x27;
adding &#x27;website/static/img/meta_opensource_logo_negative.svg&#x27;
adding &#x27;website/static/img/oss_logo.png&#x27;
adding &#x27;website/static/img/th-large-solid.svg&#x27;
adding &#x27;website/static/img/favicon/favicon.ico&#x27;
adding &#x27;website/static/js/plotUtils.js&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/METADATA&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/WHEEL&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/top_level.txt&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built ax_platform-1.2.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ax_platform-1.2.0-py3-none-any.whl
  - botorch&lt;0.16.1dev9999,&gt;=0.16.0 not satisfied by version 0.16.1</pre>

python312Packages.lerobot
<pre>adding &#x27;lerobot/utils/utils.py&#x27;
adding &#x27;lerobot/utils/visualization_utils.py&#x27;
adding &#x27;lerobot-0.4.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;lerobot-0.4.0.dist-info/METADATA&#x27;
adding &#x27;lerobot-0.4.0.dist-info/WHEEL&#x27;
adding &#x27;lerobot-0.4.0.dist-info/entry_points.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/top_level.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built lerobot-0.4.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/lerobot-0.4.0...OK
Repacking wheel as ./lerobot-0.4.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lerobot-0.4.0-py3-none-any.whl
  - wandb&lt;0.22.0,&gt;=0.20.0 not satisfied by version 0.25.0</pre>

python312Packages.sunpy
<pre>
sunpy/io/tests/test_fits.py:183: AssertionError
================================================================================= warnings summary =================================================================================
../../nix/store/zpqfbhgl05lrfp88qqkvdxqcw25hxzw6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py:1474
  /nix/store/zpqfbhgl05lrfp88qqkvdxqcw25hxzw6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/zpqfbhgl05lrfp88qqkvdxqcw25hxzw6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py:1474
  /nix/store/zpqfbhgl05lrfp88qqkvdxqcw25hxzw6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================================================================= short test summary info ==============================================================================
FAILED sunpy/io/tests/test_fits.py::test_read_memmap - AssertionError: assert False
 +  where False = isinstance(array([[3.09557e-319, 0.00000e+000, 3.03865e-319, ..., 0.00000e+000,\n        2.83628e-319, 2.94379e-319],\n       [2.93...  [2.93747e-319, 3.13984e-319, 2.94379e-319, ..., 0.00000e+000,\n        2.84261e-319, 2.83628e-319]], shape=(128, 128)), &lt;class &#x27;mmap.mmap&#x27;&gt;)
 +    where array([[3.09557e-319, 0.00000e+000, 3.03865e-319, ..., 0.00000e+000,\n        2.83628e-319, 2.94379e-319],\n       [2.93...  [2.93747e-319, 3.13984e-319, 2.94379e-319, ..., 0.00000e+000,\n        2.84261e-319, 2.83628e-319]], shape=(128, 128)) = array([[-1.25,  0.  ,  1.  , ...,  0.  ,  0.5 , -0.75],\n       [ 0.75, -0.25, -0.5 , ...,  0.25,  0.  , -0.25],\n      .....,  0.75, -0.75,  0.  ],\n       [ 0.75,  1.5 , -0.75, ...,  0.  , -0.5 ,  0.5 ]],\n      shape=(128, 128), dtype=&#x27;&gt;f8&#x27;).base
 +    and   &lt;class &#x27;mmap.mmap&#x27;&gt; = mmap.mmap
===================================================== 1 failed, 1241 passed, 181 skipped, 111 deselected, 2 warnings in 31.16s =====================================================</pre>

python313Packages.sunpy
<pre>
sunpy/io/tests/test_fits.py:183: AssertionError
================================================================================= warnings summary =================================================================================
../../nix/store/zd0i1b1admc06z39vgpml46wp56lmrjb-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474
  /nix/store/zd0i1b1admc06z39vgpml46wp56lmrjb-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/zd0i1b1admc06z39vgpml46wp56lmrjb-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474
  /nix/store/zd0i1b1admc06z39vgpml46wp56lmrjb-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================================================================= short test summary info ==============================================================================
FAILED sunpy/io/tests/test_fits.py::test_read_memmap - AssertionError: assert False
 +  where False = isinstance(array([[3.09557e-319, 0.00000e+000, 3.03865e-319, ..., 0.00000e+000,\n        2.83628e-319, 2.94379e-319],\n       [2.93...  [2.93747e-319, 3.13984e-319, 2.94379e-319, ..., 0.00000e+000,\n        2.84261e-319, 2.83628e-319]], shape=(128, 128)), &lt;class &#x27;mmap.mmap&#x27;&gt;)
 +    where array([[3.09557e-319, 0.00000e+000, 3.03865e-319, ..., 0.00000e+000,\n        2.83628e-319, 2.94379e-319],\n       [2.93...  [2.93747e-319, 3.13984e-319, 2.94379e-319, ..., 0.00000e+000,\n        2.84261e-319, 2.83628e-319]], shape=(128, 128)) = array([[-1.25,  0.  ,  1.  , ...,  0.  ,  0.5 , -0.75],\n       [ 0.75, -0.25, -0.5 , ...,  0.25,  0.  , -0.25],\n      .....,  0.75, -0.75,  0.  ],\n       [ 0.75,  1.5 , -0.75, ...,  0.  , -0.5 ,  0.5 ]],\n      shape=(128, 128), dtype=&#x27;&gt;f8&#x27;).base
 +    and   &lt;class &#x27;mmap.mmap&#x27;&gt; = mmap.mmap
===================================================== 1 failed, 1241 passed, 181 skipped, 111 deselected, 2 warnings in 35.84s =====================================================</pre>
