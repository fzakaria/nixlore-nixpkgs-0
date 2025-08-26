From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: always support ROCm
Date: Tue, 26 Aug 2025 00:34:44 +0000
Message-ID: <436500.c3222149849@nixpkgs.nixlore.dev>
In-Reply-To: <436500@nixpkgs.nixlore.dev>
References: <436500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436500#issuecomment-3222149849
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436500 --skip-package-regex python312Packages.*`
Commit: `5f54847b0e101929eed58439cd9ab7eafccb9327`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 80 packages failed to build:

- contact
- contact.dist
- dbx
- dbx.dist
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- lacus
- lacus.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- open-webui
- open-webui.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.bitsandbytes
- python313Packages.bitsandbytes.dist
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.guidance
- python313Packages.guidance.dist
- python313Packages.imagededup
- python313Packages.imagededup.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kornia
- python313Packages.kornia.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torcheval
- python313Packages.torcheval.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- rclip
- rclip.dist
- tocpdf
- tocpdf.dist
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 471 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- backgroundremover
- backgroundremover.dist
- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- easyocr (python313Packages.easyocr)
- easyocr.dist (python313Packages.easyocr.dist)
- exo
- exo.dist
- frigate
- home-assistant-component-tests.tami4
- immich-machine-learning
- immich-machine-learning.dist
- mlflow-server
- mlflow-server.dist
- mokuro
- mokuro.dist
- newelle
- nixpkgs-manual
- openai-whisper (python313Packages.openai-whisper)
- openai-whisper.dist (python313Packages.openai-whisper.dist)
- opensplat
- opensplatWithCuda
- owocr
- owocr.dist
- pianotrans
- pianotrans.dist
- pitivi
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.apricot-select
- python313Packages.apricot-select.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.asteroid-filterbanks
- python313Packages.asteroid-filterbanks.dist
- python313Packages.attacut
- python313Packages.attacut.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.botorch
- python313Packages.botorch.dist
- python313Packages.captum
- python313Packages.captum.dist
- python313Packages.clean-fid
- python313Packages.clean-fid.dist
- python313Packages.cleanvision
- python313Packages.cleanvision.dist
- python313Packages.clip
- python313Packages.clip-anytorch
- python313Packages.clip-anytorch.dist
- python313Packages.clip.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.compressed-tensors
- python313Packages.compressed-tensors.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.curated-transformers
- python313Packages.curated-transformers.dist
- python313Packages.cut-cross-entropy
- python313Packages.cut-cross-entropy.dist
- python313Packages.dctorch
- python313Packages.dctorch.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.deepwave
- python313Packages.deepwave.dist
- python313Packages.detectron2
- python313Packages.detectron2.dist
- python313Packages.diffusers
- python313Packages.diffusers.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.effdet
- python313Packages.effdet.dist
- python313Packages.einops
- python313Packages.einops.dist
- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.facenet-pytorch
- python313Packages.facenet-pytorch.dist
- python313Packages.fairscale
- python313Packages.fairscale.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.fickling
- python313Packages.fickling.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.funsor
- python313Packages.funsor.dist
- python313Packages.fvcore
- python313Packages.fvcore.dist
- python313Packages.geotorch
- python313Packages.geotorch.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.gpytorch
- python313Packages.gpytorch.dist
- python313Packages.grad-cam
- python313Packages.grad-cam.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.graphtage
- python313Packages.graphtage.dist
- python313Packages.h5io
- python313Packages.h5io.dist
- python313Packages.hyper-connections
- python313Packages.hyper-connections.dist
- python313Packages.ignite
- python313Packages.ignite.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.invisible-watermark
- python313Packages.invisible-watermark.dist
- python313Packages.iopath
- python313Packages.iopath.dist
- python313Packages.julius
- python313Packages.julius.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.lightning
- python313Packages.lightning.dist
- python313Packages.linear-operator
- python313Packages.linear-operator.dist
- python313Packages.lion-pytorch
- python313Packages.lion-pytorch.dist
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
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.local-attention
- python313Packages.local-attention.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mne
- python313Packages.mne.dist
- python313Packages.monai
- python313Packages.monai.dist
- python313Packages.monotonic-alignment-search
- python313Packages.monotonic-alignment-search.dist
- python313Packages.monty
- python313Packages.monty.dist
- python313Packages.nianet
- python313Packages.nianet.dist
- python313Packages.noisereduce
- python313Packages.noisereduce.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optimum
- python313Packages.optimum.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.outlines-core
- python313Packages.outlines-core.dist
- python313Packages.peacasso
- python313Packages.peacasso.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pomegranate
- python313Packages.pomegranate.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pyro-ppl
- python313Packages.pyro-ppl.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- python313Packages.pytorch-memlab
- python313Packages.pytorch-memlab.dist
- python313Packages.pytorch-metric-learning
- python313Packages.pytorch-metric-learning.dist
- python313Packages.pytorch-msssim
- python313Packages.pytorch-msssim.dist
- python313Packages.pytorch-pfn-extras
- python313Packages.pytorch-pfn-extras.dist
- python313Packages.pytorch3d
- python313Packages.pytorch3d.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.resize-right
- python313Packages.resize-right.dist
- python313Packages.rlcard
- python313Packages.rlcard.dist
- python313Packages.roma
- python313Packages.roma.dist
- python313Packages.rotary-embedding-torch
- python313Packages.rotary-embedding-torch.dist
- python313Packages.safetensors
- python313Packages.safetensors.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.shap
- python313Packages.shap.dist
- python313Packages.slicer
- python313Packages.slicer.dist
- python313Packages.snorkel
- python313Packages.snorkel.dist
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
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.staticvectors
- python313Packages.staticvectors.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorboardx
- python313Packages.tensorboardx.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.timm
- python313Packages.timm.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch (python313Packages.torchWithoutCuda, python313Packages.torchWithoutRocm)
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torch-geometric
- python313Packages.torch-geometric.dist
- python313Packages.torch-pitch-shift
- python313Packages.torch-pitch-shift.dist
- python313Packages.torch-tb-profiler
- python313Packages.torch-tb-profiler.dist
- python313Packages.torch.cxxdev (python313Packages.torchWithoutCuda.cxxdev, python313Packages.torchWithoutRocm.cxxdev)
- python313Packages.torch.dev (python313Packages.torchWithoutCuda.dev, python313Packages.torchWithoutRocm.dev)
- python313Packages.torch.dist (python313Packages.torchWithoutCuda.dist, python313Packages.torchWithoutRocm.dist)
- python313Packages.torch.lib (python313Packages.torchWithoutCuda.lib, python313Packages.torchWithoutRocm.lib)
- python313Packages.torchWithCuda
- python313Packages.torchWithCuda.cxxdev
- python313Packages.torchWithCuda.dev
- python313Packages.torchWithCuda.dist
- python313Packages.torchWithCuda.lib
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python313Packages.torchWithVulkan
- python313Packages.torchWithVulkan.cxxdev
- python313Packages.torchWithVulkan.dev
- python313Packages.torchWithVulkan.dist
- python313Packages.torchWithVulkan.lib
- python313Packages.torchaudio
- python313Packages.torchaudio.dist
- python313Packages.torchbench
- python313Packages.torchbench.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchdiffeq
- python313Packages.torchdiffeq.dist
- python313Packages.torchinfo
- python313Packages.torchinfo.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.torchmetrics
- python313Packages.torchmetrics.dist
- python313Packages.torchprofile
- python313Packages.torchprofile.dist
- python313Packages.torchsde
- python313Packages.torchsde.dist
- python313Packages.torchsnapshot
- python313Packages.torchsnapshot.dist
- python313Packages.torchsummary
- python313Packages.torchsummary.dist
- python313Packages.torchtnt
- python313Packages.torchtnt-nightly
- python313Packages.torchtnt-nightly.dist
- python313Packages.torchtnt.dist
- python313Packages.torchvision
- python313Packages.torchvision.dist
- python313Packages.trainer
- python313Packages.trainer.dist
- python313Packages.transformers
- python313Packages.transformers.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.treescope
- python313Packages.treescope.dist
- python313Packages.triton (python313Packages.triton-no-cuda)
- python313Packages.triton-cuda
- python313Packages.triton-cuda.dist
- python313Packages.triton.dist (python313Packages.triton-no-cuda.dist)
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.ttach
- python313Packages.ttach.dist
- python313Packages.ultralytics-thop
- python313Packages.ultralytics-thop.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.webdataset
- python313Packages.webdataset.dist
- python313Packages.x-transformers
- python313Packages.x-transformers.dist
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- python313Packages.xformers
- python313Packages.xformers.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- rembg
- rembg.dist
- rlama
- rocmPackages.aotriton (rocmPackages_6.aotriton)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- supergee
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---

Error logs: `x86_64-linux`

python313Packages.argos-translate-files
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/f2h6z25sbmw3cygl23dwmpmzxh2d00c7-python3.13-argos-translate-files-1.4.0/lib/python3.13/site-packages/argostranslatefiles/__init__.py", line 1, in <module>
    from argostranslatefiles.argostranslatefiles import *
  File "/nix/store/f2h6z25sbmw3cygl23dwmpmzxh2d00c7-python3.13-argos-translate-files-1.4.0/lib/python3.13/site-packages/argostranslatefiles/argostranslatefiles.py", line 10, in <module>
    from argostranslatefiles.formats.srt import Srt
  File "/nix/store/f2h6z25sbmw3cygl23dwmpmzxh2d00c7-python3.13-argos-translate-files-1.4.0/lib/python3.13/site-packages/argostranslatefiles/formats/srt.py", line 1, in <module>
    import pysrt
ModuleNotFoundError: No module named 'pysrt'</pre>

python313Packages.ax-platform
<pre>  )
) is not an instance of <class 'gpytorch.kernels.scale_kernel.ScaleKernel'>
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_get_model - AttributeError: 'MultiTaskGP' object has no attribute 'task_covar_module'. Did you mean: 'covar_module'?
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_pass_customized_prior - AttributeError: 'ProductKernel' object has no attribute 'base_kernel'
FAILED ax/models/tests/test_botorch_model.py::LegacyBoTorchGeneratorTest::test_fixed_prior_LegacyBoTorchGenerator - AttributeError: 'ProductKernel' object has no attribute 'base_kernel'
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_discrete_too_many_choices - AttributeError: 'list' object has no attribute 'items'
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_mixed_alternating - AttributeError: 'list' object has no attribute 'items'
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
) is not an instance of <class 'gpytorch.kernels.linear_kernel.LinearKernel'>
FAILED ax/utils/testing/tests/test_mock.py::TestMock::test_mixed_optimizer_mocks - AttributeError: 'list' object has no attribute 'items'
== 12 failed, 1348 passed, 99 deselected, 8999 warnings in 563.68s (0:09:23) ===</pre>

python313Packages.beetcamp
<pre>tests/test_real_queries.py F.                                            [ 78%]
tests/test_search.py ..........                                          [ 81%]
tests/test_track.py .................................................... [ 95%]
..................                                                       [100%]

=================================== FAILURES ===================================
________________________________ test_get_html _________________________________
tests/test_real_queries.py:18: in test_get_html
    assert html
E   AssertionError: assert ''
=============================== warnings summary ===============================
../../nix/store/cjjgrdb4nfqgxhi6ppi94l08cv812afy-python3.13-confuse-1.7.0/lib/python3.13/site-packages/confuse/util.py:126
  /nix/store/cjjgrdb4nfqgxhi6ppi94l08cv812afy-python3.13-confuse-1.7.0/lib/python3.13/site-packages/confuse/util.py:126: DeprecationWarning: 'pkgutil.get_loader' is deprecated and slated for removal in Python 3.14; use importlib.util.find_spec() instead
    loader = pkgutil.get_loader(name)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
---------- generated xml file: /build/source/.reports/test-report.xml ----------
=========================== short test summary info ============================
FAILED tests/test_real_queries.py::test_get_html - AssertionError: assert ''
============ 1 failed, 372 passed, 1 deselected, 1 warning in 0.54s ============</pre>

python313Packages.bitsandbytes
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
[ 25%] Building CXX object CMakeFiles/bitsandbytes.dir/csrc/cpu_ops.cpp.o
[ 50%] Building CXX object CMakeFiles/bitsandbytes.dir/csrc/common.cpp.o
[ 75%] Building CXX object CMakeFiles/bitsandbytes.dir/csrc/pythonInterface.cpp.o
[100%] Linking CXX shared library /build/source/bitsandbytes/libbitsandbytes_cpu.so
[100%] Built target bitsandbytes
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
    ...<4 lines>...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import 'scikit_build_core.setuptools.build_meta'

ERROR Backend 'scikit_build_core.setuptools.build_meta' is not available.</pre>

python313Packages.docling-jobkit
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>

python313Packages.guidance
<pre>  54: _PyObject_MakeTpCall.localalias
  55: _PyEval_EvalFrameDefault
  56: _PyObject_VectorcallDictTstate
  57: slot_tp_call
  58: _PyObject_MakeTpCall.localalias
  59: _PyEval_EvalFrameDefault
  60: _PyObject_VectorcallDictTstate
  61: slot_tp_call
  62: _PyObject_MakeTpCall.localalias
  63: _PyEval_EvalFrameDefault
  64: PyEval_EvalCode
  65: builtin_exec
  66: cfunction_vectorcall_FASTCALL_KEYWORDS
  67: _PyEval_EvalFrameDefault
  68: pymain_run_module
  69: Py_RunMain.localalias
  70: __libc_start_call_main
  71: __libc_start_main_alias_1
  72: _start
= 1 failed, 1549 passed, 1 skipped, 18 deselected, 246 xfailed, 3 warnings in 25.76s =</pre>

python313Packages.imagededup
<pre>Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/q8gb2zlc6x12zib5x9pnb69n6qw15vas-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_retrieval.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/g7m7k9c2v4070gjz56izzgy5m61qf1yp-pytest-warnings-none.patch
patching file tests/test_cnn.py
Hunk #2 FAILED at 892.
1 out of 2 hunks FAILED -- saving rejects to file tests/test_cnn.py.rej
patching file tests/test_hashing.py
Hunk #2 FAILED at 801.
1 out of 2 hunks FAILED -- saving rejects to file tests/test_hashing.py.rej</pre>

python313Packages.kornia
<pre>adding 'kornia/x/__init__.py'
adding 'kornia/x/callbacks.py'
adding 'kornia/x/trainer.py'
adding 'kornia/x/trainers.py'
adding 'kornia/x/utils.py'
adding 'kornia-0.8.1.dist-info/licenses/LICENSE'
adding 'kornia-0.8.1.dist-info/METADATA'
adding 'kornia-0.8.1.dist-info/WHEEL'
adding 'kornia-0.8.1.dist-info/top_level.txt'
adding 'kornia-0.8.1.dist-info/zip-safe'
adding 'kornia-0.8.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built kornia-0.8.1-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kornia-0.8.1-py2.py3-none-any.whl
  - kornia-rs>=0.1.9 not satisfied by version 0.1.2</pre>

python313Packages.lm-eval
<pre>adding 'lm_eval/tasks/xwinograd/xwinograd_jp.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_pt.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_ru.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_zh.yaml'
adding 'lm_eval-0.4.9.1.dist-info/licenses/LICENSE.md'
adding 'lm_eval-0.4.9.1.dist-info/METADATA'
adding 'lm_eval-0.4.9.1.dist-info/WHEEL'
adding 'lm_eval-0.4.9.1.dist-info/entry_points.txt'
adding 'lm_eval-0.4.9.1.dist-info/top_level.txt'
adding 'lm_eval-0.4.9.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built lm_eval-0.4.9.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 48 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lm_eval-0.4.9.1-py3-none-any.whl
  - datasets<4.0,>=2.16.0 not satisfied by version 4.0.0</pre>

python313Packages.pandas-stubs
<pre>FAILED tests/test_resampler.py::test_aggregate_series - FutureWarning: The provided callable <function sum at 0x7ffff6331260> is cu...
FAILED tests/test_resampler.py::test_aggregate_series_combinations - FutureWarning: The provided callable <function sum at 0x7ffff6331260> is cu...
FAILED tests/test_resampler.py::test_aggregate_frame_combinations - FutureWarning: The provided callable <function sum at 0x7ffff6331260> is cu...
FAILED tests/test_scalars.py::test_timedelta_construction - Failed: DID NOT WARN. No warnings of type (<class 'FutureWarning'>,) were e...
FAILED tests/test_scalars.py::test_timestamp_misc_methods - FutureWarning: 'H' is deprecated and will be removed in a future version, p...
FAILED tests/test_series.py::test_groupby_result - RuntimeError: Expected type '<class 'int'>' but got '<class 'numpy.int64'>'
FAILED tests/test_series.py::test_groupby_result_for_ambiguous_indexes - FutureWarning: The default of observed=False is deprecated and will be chan...
FAILED tests/test_series.py::test_types_groupby_agg - FutureWarning: The provided callable <built-in function sum> is currently u...
FAILED tests/test_series.py::test_types_groupby_aggregate - FutureWarning: The provided callable <built-in function sum> is currently u...
FAILED tests/test_series.py::test_types_window - FutureWarning: The provided callable <built-in function sum> is currently u...
FAILED tests/test_series.py::test_types_agg - FutureWarning: The provided callable <built-in function min> is currently u...
FAILED tests/test_series.py::test_types_aggregate - FutureWarning: The provided callable <built-in function min> is currently u...
FAILED tests/test_series.py::test_series_reindex_like - Failed: DID NOT WARN. No warnings of type (<class 'FutureWarning'>,) were e...
FAILED tests/test_timefuncs.py::test_series_dt_accessors - FutureWarning: The behavior of DatetimeProperties.to_pydatetime is deprecat...
FAILED tests/test_timefuncs.py::test_to_timedelta_units - Failed: DID NOT WARN. No warnings of type (<class 'FutureWarning'>,) were e...
FAILED tests/test_windowing.py::test_rolling_aggregate - FutureWarning: The provided callable <function mean at 0x7ffff6332660> is c...
FAILED tests/test_windowing.py::test_rolling_aggregate_series - FutureWarning: The provided callable <function mean at 0x7ffff6332660> is c...
FAILED tests/test_windowing.py::test_expanding_aggregate - FutureWarning: The provided callable <function mean at 0x7ffff6332660> is c...
FAILED tests/test_windowing.py::test_expanding_aggregate_series - FutureWarning: The provided callable <function mean at 0x7ffff6332660> is c...
========== 50 failed, 1014 passed, 14 skipped, 39 deselected in 7.41s ==========</pre>

python313Packages.pgmpy
<pre>adding 'pgmpy/utils/example_models/pigs.bif.gz'
adding 'pgmpy/utils/example_models/sachs.bif.gz'
adding 'pgmpy/utils/example_models/survey.bif.gz'
adding 'pgmpy/utils/example_models/water.bif.gz'
adding 'pgmpy/utils/example_models/win95pts.bif.gz'
adding 'pgmpy-1.0.0.dist-info/licenses/AUTHORS.rst'
adding 'pgmpy-1.0.0.dist-info/licenses/LICENSE'
adding 'pgmpy-1.0.0.dist-info/METADATA'
adding 'pgmpy-1.0.0.dist-info/WHEEL'
adding 'pgmpy-1.0.0.dist-info/top_level.txt'
adding 'pgmpy-1.0.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built pgmpy-1.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pgmpy-1.0.0-py3-none-any.whl
  - pyro-ppl not installed</pre>

python313Packages.torcheval
<pre>  /build/source/torcheval/metrics/classification/binned_precision_recall_curve.py:79: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    else torch.tensor(threshold, device=self.device)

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
FAILED tests/metrics/functional/classification/test_auroc.py::TestBinaryAUROC::test_auroc_base - AssertionError: The values for attribute 'dtype' do not match: torch.float64 != torch.float32.
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute 'dtype' do not match: torch.float64 != torch.float32.
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_update_input_shape_different - AssertionError: The values for attribute 'dtype' do not match: torch.float64 != torch.float32.
FAILED tests/metrics/window/test_auroc.py::TestWindowedBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute 'dtype' do not match: torch.float64 != torch.float32.
====== 4 failed, 429 passed, 10 skipped, 42 warnings in 287.05s (0:04:47) ======</pre>

python313Packages.ultralytics
<pre>0.04s teardown tests/test_python.py::test_grayscale[segment-model4-coco8-seg.yaml]
0.03s call     tests/test_python.py::test_grayscale[detect-model2-coco8.yaml]
0.02s call     tests/test_python.py::test_grayscale[segment-model4-coco8-seg.yaml]
0.02s teardown tests/test_python.py::test_utils_benchmarks
0.02s call     tests/test_python.py::test_classify_transforms_train[augmix-0.2-False]
0.02s call     tests/test_python.py::test_grayscale[pose-model0-coco8-pose.yaml]
0.01s call     tests/test_python.py::test_classify_transforms_train[None-0.0-False]
0.01s call     tests/test_python.py::test_nn_modules_block
0.01s call     tests/test_python.py::test_classify_transforms_train[randaugment-0.5-True]
0.01s call     tests/test_python.py::test_classify_transforms_train[autoaugment-0.0-True]
0.01s setup    tests/test_python.py::test_utils_ops
0.01s call     tests/test_python.py::test_utils_checks

(14 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_python.py::test_grayscale[pose-model0-coco8-pose.yaml] - ConnectionError: ❌  Download failure for https://ultralytics.com/assets/coco8-pose.zip. Environment is not online.
FAILED tests/test_python.py::test_grayscale[obb-model1-dota8.yaml] - ConnectionError: ❌  Download failure for https://ultralytics.com/assets/dota8.zip. Environment is not online.
FAILED tests/test_python.py::test_grayscale[detect-model2-coco8.yaml] - ConnectionError: ❌  Download failure for https://ultralytics.com/assets/coco8.zip. Environment is not online.
FAILED tests/test_python.py::test_grayscale[segment-model4-coco8-seg.yaml] - ConnectionError: ❌  Download failure for https://ultralytics.com/assets/coco8-seg.zip. Environment is not online.
===== 4 failed, 16 passed, 11 skipped, 40 deselected, 4 warnings in 10.26s =====</pre>

whisperx
<pre>adding 'whisperx/vads/vad.py'
adding 'whisperx-3.4.2.dist-info/licenses/LICENSE'
adding 'whisperx-3.4.2.dist-info/METADATA'
adding 'whisperx-3.4.2.dist-info/WHEEL'
adding 'whisperx-3.4.2.dist-info/entry_points.txt'
adding 'whisperx-3.4.2.dist-info/top_level.txt'
adding 'whisperx-3.4.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built whisperx-3.4.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/whisperx-3.4.2...OK
Repacking wheel as ./whisperx-3.4.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for whisperx-3.4.2-py3-none-any.whl
  - ctranslate2<4.5.0 not satisfied by version 4.6.0</pre>
